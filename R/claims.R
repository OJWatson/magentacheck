#' Read the claims register
#'
#' Each claim has `id`, `section`, `claim`, `criterion` and a `test` that says how
#' it is measured. `status` may be set by hand to `open` (criterion met, something
#' material unresolved), in which case `note` is required. A `report` test has no
#' criterion: the claim is measured and shown, not tested, and needs a `note`
#' saying why.
#'
#' @param path Path to `claims.yml`.
#' @export
read_claims <- function(path = file.path(mc_root(), "claims.yml")) {
  cl <- yaml::read_yaml(path)
  if (!length(cl)) stop("empty register")
  for (c in cl) {
    miss <- setdiff(c("id", "section", "claim", "criterion", "test"), names(c))
    if (length(miss)) stop("claim ", c$id %||% "?", " lacks ", paste(miss, collapse = ", "))
    if (!c$test$type %in% TEST_TYPES) stop("claim ", c$id, ": unknown test type ", c$test$type)
    if (identical(c$status, "open") && is.null(c$note)) stop("claim ", c$id, " is open without a note")
    if (c$test$type == "report" && is.null(c$note)) stop("claim ", c$id, " is reported without a note")
  }
  ids <- vapply(cl, `[[`, "", "id")
  if (anyDuplicated(ids)) stop("duplicate ids: ", paste(ids[duplicated(ids)], collapse = ", "))
  names(cl) <- ids
  cl
}

TEST_TYPES <- c("target", "equivalence", "spread", "drift", "runtime", "report", "pending")

#' Evaluate every claim for one magenta label against the bank
#'
#' @param candidate Label under `data/` of the magenta runs, e.g. `magenta-8a3e5ed`.
#' @param reference Label of the malariasimulation bank.
#' @param config Bank configuration compared against.
#' @param candidate_config magenta configuration (`params.yml` magenta_configs), or
#'   "default" for magenta as it is.
#' @return A data frame with one row per claim (`id, section, status, measured`), with
#'   the per-cell results for each claim in attribute `cells`.
#' @export
evaluate_claims <- function(candidate = latest_label("magenta"), reference = latest_label("ms"),
                            config = REFERENCE[["config"]], claims = read_claims(),
                            candidate_config = "default") {
  grid <- utils::read.csv(file.path(mc_root(), "grid.csv"), stringsAsFactors = FALSE)
  cand_cf <- function(x) x[magenta_config(x) == candidate_config, ]
  ref <- read_label(reference); ref <- ref[ref$config %in% config, ]
  runs_all <- read_label(reference, "runs"); runs_ref <- runs_all[runs_all$config %in% config, ]
  ts_ref <- read_label(reference, "timeseries"); ts_ref <- ts_ref[ts_ref$config %in% config, ]
  dat <- list(grid = grid, cand = cand_cf(read_label(candidate)), ref = ref,
              ts = cand_cf(read_label(candidate, "timeseries")), ts_ref = ts_ref,
              runs_cand = cand_cf(read_label(candidate, "runs")), runs_ref = runs_ref, runs_all = runs_all)
  # the EIR target claims first: scenarios where either model misses the requested
  # EIR are left out of the comparisons
  first <- vapply(claims, function(cl) cl$test$type == "target", TRUE)
  res <- lapply(claims[first], evaluate_claim, dat = dat)
  dat$off_target <- unique(unlist(lapply(res, function(r) r$cells$scenario[r$cells$verdict != "equivalent"])))
  res <- c(res, lapply(claims[!first], evaluate_claim, dat = dat))[names(claims)]
  out <- data.frame(id = names(claims),
                    section = vapply(claims, `[[`, "", "section"),
                    status = vapply(res, `[[`, "", "status"),
                    measured = vapply(res, `[[`, "", "measured"),
                    row.names = NULL)
  attr(out, "cells") <- lapply(res, `[[`, "cells")
  attr(out, "labels") <- c(candidate = candidate, reference = reference, config = config,
                           candidate_config = candidate_config)
  out
}

#' Most recent label of a model under data/
#'
#' For magenta, the most recent label holding runs in `config`: "default" for magenta
#' as it is, or a configuration in `params.yml` magenta_configs.
#' @param model magenta, ms (malariasimulation) or fleet.
#' @param config magenta configuration.
#' @param must If FALSE, NA when there is none.
#' @export
latest_label <- function(model = c("magenta", "ms", "fleet"), config = "default", must = TRUE) {
  model <- match.arg(model)
  d <- list.dirs(file.path(mc_root(), "data"), recursive = FALSE, full.names = TRUE)
  d <- d[startsWith(basename(d), paste0(model, "-"))]
  meta <- lapply(d, function(x) yaml::read_yaml(file.path(x, "meta.yml")))
  if (model == "magenta") {
    keep <- vapply(meta, function(m) config %in% (m$configs %||% "default"), TRUE)
    d <- d[keep]; meta <- meta[keep]
  }
  if (!length(d)) if (must) stop("no ", model, " runs under data/") else return(NA_character_)
  dates <- vapply(meta, function(m) as.character(m$date), "")
  basename(d[order(dates, decreasing = TRUE)][1])
}

claim_scenarios <- function(test, grid) {
  if (!is.null(test$scenarios)) return(test$scenarios)
  grid$scenario[grid$group %in% test$group]
}

pct <- function(x, digits = 1) sprintf(paste0("%+.", digits, "f%%"), 100 * x)

#' @rdname evaluate_claims
#' @param cl One claim.
#' @param dat Data list built by [evaluate_claims()].
#' @export
evaluate_claim <- function(cl, dat) {
  t <- cl$test
  if (t$type == "pending") return(list(status = "untested", measured = t$reason, cells = NULL))
  want <- claim_scenarios(t, dat$grid)
  have <- intersect(want, intersect(unique(dat$cand$scenario), unique(dat$ref$scenario)))
  if (!length(have)) {
    return(list(status = "untested", measured = "scenarios not yet run", cells = NULL))
  }
  cov <- if (length(have) < length(want)) sprintf(" (%d of %d scenarios run)", length(have), length(want)) else ""
  off <- if (t$type %in% c("equivalence", "spread", "drift")) intersect(have, dat$off_target)
  if (length(off)) {
    have <- setdiff(have, off)
    cov <- paste0(cov, sprintf(" (%s left out, EIR off target)", paste(off, collapse = ", ")))
  }
  sel <- function(x) x[x$scenario %in% have & x$metric %in% t$metric &
                       (if (is.null(t$band)) x$band == "all" else x$band %in% t$band), ]
  if (t$type %in% c("equivalence", "spread") && !(nrow(sel(dat$cand)) && nrow(sel(dat$ref)))) {
    return(list(status = "untested", measured = "metric not in the stored runs", cells = NULL))
  }
  r <- switch(t$type,
    target = {
      f <- function(x, who) {
        x <- x[x$scenario %in% have & x$metric == "realised_eir" & x$band == "all", ]
        x$r <- x$value / dat$grid$EIR[match(x$scenario, dat$grid$scenario)] - 1
        s <- stats::aggregate(x["r"], x["scenario"], function(v) c(d = mean(v), se = stats::sd(v) / sqrt(length(v))))
        equivalence(data.frame(scenario = s$scenario, model = who, d = s$r[, "d"], se = s$r[, "se"]), t$tol)
      }
      x <- rbind(f(dat$cand, "magenta"), f(dat$ref, "malariasimulation"))
      x <- x[order(match(x$scenario, have)), ]
      off <- x[x$verdict != "equivalent", ]
      list(ok = all(x$verdict[x$model == "magenta"] == "equivalent"), cells = x,
           measured = sprintf("within %g%% of the requested EIR in %d of %d scenarios in magenta and %d in malariasimulation%s",
                              100 * t$tol, sum(x$verdict[x$model == "magenta"] == "equivalent"), length(have),
                              sum(x$verdict[x$model == "malariasimulation"] == "equivalent"),
                              if (nrow(off)) paste0("; not shown to be in ", paste(sprintf("%s (%s %s)", off$scenario, off$model, pct(off$d)), collapse = ", "),
                                                    ", left out of the comparisons") else ""))
    },
    equivalence = {
      x <- compare_cells(sel(dat$cand), sel(dat$ref))
      if (!is.null(t$min_ref)) x <- x[x$mean_ref >= t$min_ref, ]
      m <- rep_matrix(sel(dat$ref), x)
      mc <- rep_matrix(sel(dat$cand), x)
      full <- colSums(!is.finite(m)) == 0 & is.finite(x$mean_cand) & is.finite(x$se)
      x <- x[full, ]; m <- m[, full, drop = FALSE]; mc <- mc[, full, drop = FALSE]
      b <- replicate_band(m)
      x$lower <- b$lower / x$mean_ref - 1
      x$upper <- b$upper / x$mean_ref - 1
      x <- equivalence(x, t$tol)
      x$ok <- x$verdict == "equivalent"
      r <- outside_rates(m, mc)
      n_eq <- sum(x$verdict == "equivalent"); n_diff <- sum(x$verdict == "different")
      w <- which.max(abs(x$d))
      where <- paste(c(if (length(t$metric) > 1) x$metric[w], if (!is.null(t$band)) x$band[w], x$scenario[w]),
                     collapse = ", ")
      list(ok = n_diff == 0 && n_eq >= EQ_SHARE * nrow(x), cells = x,
           measured = sprintf(paste("equivalent within %g%% in %d of %d cells, different in %d;",
                                    "median difference %.1f%%, largest %s at %s; a magenta run is outside",
                                    "malariasimulation's replicate band in %.0f%% of cells, a malariasimulation run in %.0f%%"),
                              100 * t$tol, n_eq, nrow(x), n_diff, 100 * stats::median(abs(x$d)), pct(x$d[w]), where,
                              100 * mean(r$candidate), 100 * mean(r$held_out)))
    },
    spread = {
      x <- spread_ratio(compare_cells(sel(dat$cand), sel(dat$ref)))
      share <- mean(!x$inside)
      list(ok = share <= t$max_outside, cells = x,
           measured = sprintf("SD ratio %.2f to %.2f; outside the 95%% interval in %d of %d cells",
                              min(x$ratio), max(x$ratio), sum(!x$inside), nrow(x)))
    },
    drift = {
      f <- function(ts) {
        x <- window_drift(ts[ts$scenario %in% have & ts$metric %in% t$metric, ])
        x$flat <- abs(x$slope) <= t$tol + SE_K * x$se
        x
      }
      x <- merge(f(dat$ts), f(dat$ts_ref), by = c("scenario", "metric"), suffixes = c("", "_ref"))
      x$ok <- x$flat | !x$flat_ref
      w <- which.max(abs(x$slope)); wr <- which.max(abs(x$slope_ref))
      list(ok = all(x$ok), cells = x,
           measured = sprintf("magenta flat in %d of %d cells, largest %+.2f%%/yr (%s, %s); malariasimulation flat in %d, largest %+.2f%%/yr (%s, %s)",
                              sum(x$flat), nrow(x), x$slope[w], x$metric[w], x$scenario[w],
                              sum(x$flat_ref), x$slope_ref[wr], x$metric[wr], x$scenario[wr]))
    },
    report = {
      x <- merge(reduction(dat$ts[dat$ts$scenario %in% have & dat$ts$metric %in% t$metric, ], t$pre, t$post),
                 reduction(dat$ts_ref[dat$ts_ref$scenario %in% have & dat$ts_ref$metric %in% t$metric, ], t$pre, t$post),
                 by = c("scenario", "metric"), suffixes = c("_cand", "_ref"))
      x$diff <- x$reduction_cand - x$reduction_ref
      w <- which.max(abs(x$diff))
      list(ok = NA, cells = x,
           measured = sprintf(paste("reductions in magenta are %+.0f to %+.0f percentage points from malariasimulation's",
                                    "over %d cells; furthest for %s at %s, %.0f%% against %.0f%%"),
                              100 * min(x$diff), 100 * max(x$diff), nrow(x), x$metric[w], x$scenario[w],
                              100 * x$reduction_cand[w], 100 * x$reduction_ref[w]))
    },
    runtime = {
      # a test can name its own malariasimulation configuration
      rr <- if (is.null(t$config)) dat$runs_ref else dat$runs_all[dat$runs_all$config %in% t$config, ]
      f <- function(r) stats::aggregate(r["elapsed_min"], r["scenario"], mean)
      x <- merge(f(dat$runs_cand[dat$runs_cand$scenario %in% have, ]),
                 f(rr[rr$scenario %in% have, ]), by = "scenario", suffixes = c("_cand", "_ref"))
      x$ratio <- x$elapsed_min_cand / x$elapsed_min_ref
      x$ok <- x$ratio <= t$max_ratio
      list(ok = all(x$ok), cells = x,
           measured = sprintf("magenta takes %.2fx to %.2fx the time of malariasimulation with %s; %.0f to %.0f min against %.0f to %.0f",
                              min(x$ratio), max(x$ratio), CONFIGS[[unique(rr$config)]],
                              min(x$elapsed_min_cand), max(x$elapsed_min_cand),
                              min(x$elapsed_min_ref), max(x$elapsed_min_ref)))
    })
  status <- if (is.na(r$ok)) "reported" else if (r$ok) "pass" else "fail"
  if (identical(cl$status, "open") && status == "pass") status <- "open"
  list(status = status, measured = paste0(r$measured, cov), cells = r$cells)
}

# mean over replicates of the relative reduction from the years in `pre` to the
# years in `post`, per scenario and metric
reduction <- function(ts, pre, post) {
  m <- function(w) {
    x <- ts[ts$year > w[1] & ts$year < w[2], ]
    stats::aggregate(x["value"], x[c("scenario", "metric", "rep")], mean)
  }
  x <- merge(m(pre), m(post), by = c("scenario", "metric", "rep"), suffixes = c("_pre", "_post"))
  x$reduction <- 1 - x$value_post / x$value_pre
  stats::aggregate(x["reduction"], x[c("scenario", "metric")], mean)
}
