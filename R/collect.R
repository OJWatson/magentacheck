#' Summarise raw run files into the stored tables
#'
#' Reads the per-run rds files written by `analysis/functions.R` (one per scenario,
#' model and replicate) and returns the three tables stored under `data/<label>/`:
#' `reps` (window mean of every metric per replicate), `timeseries` (whole-population
#' metrics per 73-day period) and `runs` (seed, runtime, host per run).
#'
#' malariasimulation has no prophylaxis state: a treated person returns to S and is
#' protected there. magenta holds them in P, so its S is reported as S + P.
#'
#' @param files Paths to run rds files.
#' @param window Years averaged over, after burn-in.
#' @export
collect_runs <- function(files, window = WINDOW) {
  out <- lapply(files, function(f) summarise_run(readRDS(f), window))
  list(reps = do.call(rbind, lapply(out, `[[`, "reps")),
       timeseries = do.call(rbind, lapply(out, `[[`, "timeseries")),
       runs = do.call(rbind, lapply(out, `[[`, "runs")))
}

model_config <- function(r) {
  if (r$model == "magenta") return(c("magenta", if (is.null(r$config)) NA else r$config))
  if (!is.null(r$config)) return(c("ms", r$config))
  switch(r$model, magenta = c("magenta", NA), malariasimulation_p25 = c("ms", "parity"),
         malariasimulation = c("ms", "default"), stop("unknown model ", r$model))
}

#' @rdname collect_runs
#' @param r One run as read from its rds.
#' @export
summarise_run <- function(r, window = WINDOW) {
  mc <- model_config(r)
  N <- r$N
  K <- length(r$snaps) - 1L
  sn <- r$snaps[-1]
  pr <- r$periods
  if (mc[1] == "ms") pr <- pr[-1, ]          # first ms row is the day-1 set-up step
  stopifnot(nrow(pr) == K)
  # counts by age band per period (magenta runs before its age-band loggers have none)
  pb <- r$period_bands
  if (!is.null(pb)) pb <- pb[pb$period >= 1, ]
  rate <- function(v, bands = BANDS) {
    if (is.null(pb[[v]])) return(rep(NA_real_, K))
    i <- pb$band %in% bands
    365 * as.numeric(tapply(pb[[v]][i], pb$period[i], sum) / tapply(pb$person_days[i], pb$period[i], sum))
  }
  pf <- vapply(sn, function(x) {
    b <- x$by_band; i <- b$band %in% c("2-5", "5-10")
    sum(b$prev_micro[i] * b$n[i]) / sum(b$n[i])
  }, numeric(1))
  omega <- vapply(sn, `[[`, numeric(1), "omega")
  if (mc[1] == "magenta") {
    g <- data.frame(realised_eir = 365 * pr$inf_bites / (pr$days * N) / omega,
      m = vapply(sn, function(x) x$mos_n %||% NA_real_, numeric(1)) / N,
      kappa = vapply(sn, function(x) if (is.null(x$kappa_lag)) NA_real_ else x$kappa_lag, numeric(1)),
      z = pr$inf_bites / pr$bites,
      clin_all = 365 * pr$inc_all, clin_u5 = 365 * pr$inc_05,
      sev_all = 365 * pr$sev_all, sev_u5 = 365 * pr$sev_05,
      inf_all = rate("inc_inf"), treated_all = rate("treated"),
      S = pr$S + pr$P, D = pr$D, A = pr$A, U = pr$U, T = pr$T)
  } else {
    g <- data.frame(realised_eir = pr$EIR_adult, m = pr$total_M / N * r$snaps[[1]]$omega,
      kappa = pr$kappa_lag, z = pr$Im / pr$total_M,
      clin_all = rate("inc_clin"), clin_u5 = rate("inc_clin", BANDS[1:3]),
      sev_all = rate("inc_sev"), sev_u5 = rate("inc_sev", BANDS[1:3]),
      inf_all = rate("inc_inf"),
      treated_all = if (is.null(pr$n_treated)) NA_real_ else 365 * pr$n_treated / (pr$days * N),
      S = pr$S / N, D = pr$D / N, A = pr$A / N, U = pr$U / N, T = pr$T / N)
  }
  g$pfpr_2_10 <- pf
  chunk <- seq_len(K)
  year_mid <- (chunk - 0.5) * CHUNK_DAYS / 365
  id <- data.frame(scenario = r$scenario, model = mc[1], config = mc[2], rep = r$rep, seed = r$seed)

  ts <- data.frame(id[rep(1, K * ncol(g)), ], chunk = rep(chunk, ncol(g)),
                   year = rep(year_mid, ncol(g)), metric = rep(names(g), each = K),
                   value = unlist(g, use.names = FALSE), row.names = NULL)

  inw <- year_mid > window[1] & year_mid < window[2]
  glob <- data.frame(metric = names(g), band = "all",
                     value = vapply(g, function(v) mean(v[inw], na.rm = TRUE), numeric(1)))

  # snapshots at the end of each period, by age band
  year_end <- chunk * CHUNK_DAYS / 365
  inb <- which(year_end > window[1] & year_end < window[2])
  bb <- do.call(rbind, lapply(sn[inb], function(x) {
    b <- x$by_band
    b$age_share <- b$n / sum(b$n)
    b$S <- b$S + b$P                         # P is 0 in malariasimulation, see below
    b[c("band", BAND_METRICS)]
  }))
  bm <- stats::aggregate(bb[BAND_METRICS], bb["band"], mean)
  band <- data.frame(metric = rep(BAND_METRICS, each = nrow(bm)), band = rep(bm$band, length(BAND_METRICS)),
                     value = unlist(bm[BAND_METRICS], use.names = FALSE))
  # infections, clinical and severe cases per person-year by band, over the window
  if (!is.null(pb)) {
    w <- pb[pb$period %in% chunk[inw], ]
    v <- intersect(c("inc_inf", "inc_clin", "inc_sev"), names(w))
    ci <- stats::aggregate(w[c(v, "person_days")], w["band"], sum)
    nm <- c(inc_inf = "inf_age", inc_clin = "clin_age", inc_sev = "sev_age")
    band <- rbind(band, data.frame(metric = rep(nm[v], each = nrow(ci)), band = rep(ci$band, length(v)),
                                   value = unlist(lapply(v, function(x) 365 * ci[[x]] / ci$person_days)),
                                   row.names = NULL))
  }
  reps <- cbind(id[rep(1, nrow(glob) + nrow(band)), ], rbind(glob, band), row.names = NULL)
  runs <- cbind(id, N = N, years = K * CHUNK_DAYS / 365, elapsed_min = r$elapsed / 60,
                host = r$host %||% NA_character_,
                finished = format(r$finished %||% NA, "%Y-%m-%d %H:%M"),
                magenta_sha = unname(r$versions["magenta_sha"]),
                malariasimulation = unname(r$versions["malariasimulation"]))
  list(reps = reps, timeseries = ts, runs = runs)
}

`%||%` <- function(a, b) if (is.null(a)) b else a
`%|na|%` <- function(a, b) if (is.na(a)) b else a

# magenta's configuration of each row, "default" for magenta as it is
magenta_config <- function(x) ifelse(is.na(x$config), "default", x$config)

#' Write and read the stored tables for one label
#'
#' @param tabs Output of [collect_runs()].
#' @param label Directory name under `data/`, e.g. `ms-3.0.0` or `magenta-8a3e5ed`.
#' @param meta Named list written to `meta.yml` (versions, sha, N, years, source).
#' @export
write_label <- function(tabs, label, meta, root = mc_root()) {
  d <- file.path(root, "data", label)
  dir.create(d, showWarnings = FALSE, recursive = TRUE)
  num <- function(x) { x$value <- signif(x$value, 6); x }
  utils::write.csv(num(tabs$reps), gzfile(file.path(d, "reps.csv.gz")), row.names = FALSE)
  utils::write.csv(num(tabs$timeseries), gzfile(file.path(d, "timeseries.csv.gz")), row.names = FALSE)
  utils::write.csv(tabs$runs, file.path(d, "runs.csv"), row.names = FALSE)
  yaml::write_yaml(meta, file.path(d, "meta.yml"))
  invisible(d)
}

#' @rdname write_label
#' @param what One of `reps`, `timeseries`, `runs`.
#' @details `label` may be several labels, as [latest_label()] gives them: the first
#'   holds the whole grid and each later one, holding only some groups (`groups` in
#'   its `meta.yml`), replaces those groups' scenarios.
#' @export
read_label <- function(label, what = "reps", root = mc_root()) {
  if (length(label) > 1) {
    x <- read_label(label[1], what, root)
    for (l in label[-1]) {
      y <- read_label(l, what, root)
      x <- rbind(x[!x$scenario %in% label_scenarios(l, root), intersect(names(x), names(y))],
                 y[intersect(names(x), names(y))])
    }
    return(x)
  }
  d <- file.path(root, "data", label)
  f <- switch(what, reps = "reps.csv.gz", timeseries = "timeseries.csv.gz", runs = "runs.csv")
  # fleet is deterministic: one values.csv in place of replicates
  if (what == "reps" && !file.exists(file.path(d, f))) f <- "values.csv"
  x <- utils::read.csv(file.path(d, f), stringsAsFactors = FALSE)
  if (is.null(x$rep)) x$rep <- 1
  x$label <- label
  attr(x, "meta") <- yaml::read_yaml(file.path(d, "meta.yml"))
  x
}

# grid groups a label holds: those in its meta.yml, or the whole grid
label_groups <- function(label, root = mc_root()) {
  g <- yaml::read_yaml(file.path(root, "data", label, "meta.yml"))$groups
  if (is.null(g)) unique(utils::read.csv(file.path(root, "grid.csv"))$group) else unlist(g)
}

label_scenarios <- function(label, root = mc_root()) {
  grid <- utils::read.csv(file.path(root, "grid.csv"), stringsAsFactors = FALSE)
  grid$scenario[grid$group %in% label_groups(label, root)]
}

#' Repository root
#' @export
mc_root <- function(path = getwd()) {
  p <- normalizePath(path)
  while (!file.exists(file.path(p, "claims.yml"))) {
    up <- dirname(p)
    if (up == p) stop("not inside magentacheck (no claims.yml found)")
    p <- up
  }
  p
}
