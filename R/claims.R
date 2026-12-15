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

TEST_TYPES <- c("target", "equivalence", "reduction", "spread", "drift", "runtime", "report", "pending")

#' Evaluate every claim for one magenta label against the bank
#'
#' Scenarios where malariasimulation, over all its replicates, is different from the
#' requested EIR (the target test) are left out of the equivalence, spread and drift
#' claims, so every run is scored on the same cells.
#'
#' @param candidate Label under `data/` of the magenta runs, e.g. `magenta-8a3e5ed`.
#'   The reference label scores malariasimulation against itself, its odd replicates
#'   against its even ones (5 against 5, so a conservative yardstick of what noise
#'   alone gives).
#' @param reference Label of the malariasimulation bank.
#' @param config Bank configuration compared against.
#' @param candidate_config magenta configuration (`params.yml` magenta_configs), or
#'   "default" for magenta as it is.
#' @return A data frame with one row per claim (`id, section, status, measured`, and
#'   the pooled difference `d, d_lo, d_hi, tau` with `underpowered`), with the
#'   per-cell results for each claim in attribute `cells`.
#' @export
evaluate_claims <- function(candidate = latest_label("magenta"), reference = latest_label("ms"),
                            config = REFERENCE[["config"]], claims = read_claims(),
                            candidate_config = "default") {
  grid <- utils::read.csv(file.path(mc_root(), "grid.csv"), stringsAsFactors = FALSE)
  ref <- read_label(reference); ref <- ref[ref$config %in% config, ]
  runs_all <- read_label(reference, "runs"); runs_ref <- runs_all[runs_all$config %in% config, ]
  ts_ref <- read_label(reference, "timeseries"); ts_ref <- ts_ref[ts_ref$config %in% config, ]
  eq <- eq_params()
  # scenarios where malariasimulation misses the requested EIR are left out of the
  # comparisons
  off <- lapply(Filter(function(cl) cl$test$type == "target", claims), function(cl) {
    x <- on_target(ref, ref, grid, claim_scenarios(cl$test, grid), cl$test$tol, eq)
    x$scenario[x$verdict == "different"]
  })
  if (identical(candidate, reference)) {
    odd <- function(x) x[x$rep %% 2 == 1, ]
    even <- function(x) x[x$rep %% 2 == 0, ]
    dat <- list(cand = odd(ref), ref = even(ref), ts = odd(ts_ref), ts_ref = even(ts_ref),
                runs_cand = odd(runs_all), runs_ref = even(runs_ref), runs_all = even(runs_all),
                name = "malariasimulation (odd runs)", self = TRUE)
  } else {
    cand_cf <- function(x) x[magenta_config(x) == candidate_config, ]
    dat <- list(cand = cand_cf(read_label(candidate)), ref = ref, ts = cand_cf(read_label(candidate, "timeseries")),
                ts_ref = ts_ref, runs_cand = cand_cf(read_label(candidate, "runs")), runs_ref = runs_ref,
                runs_all = runs_all, name = "magenta")
  }
  dat <- c(dat, list(grid = grid, eq = eq, off_target = unique(unlist(off))))
  res <- lapply(claims, evaluate_claim, dat = dat)
  num <- function(k) vapply(res, function(r) as.numeric(r$pool[[k]] %||% NA), 0)
  out <- data.frame(id = names(claims),
                    section = vapply(claims, `[[`, "", "section"),
                    status = vapply(res, `[[`, "", "status"),
                    measured = vapply(res, `[[`, "", "measured"),
                    d = num("d"), d_lo = num("lo"), d_hi = num("hi"), tau = num("tau"),
                    underpowered = vapply(res, function(r) isTRUE(r$pool$underpowered), TRUE),
                    row.names = NULL)
  attr(out, "cells") <- lapply(res, `[[`, "cells")
  attr(out, "labels") <- list(candidate = candidate, reference = reference, config = config,
                              candidate_config = candidate_config)
  out
}

# Realised against requested EIR per scenario, as cells for equivalence(): d is
# realised / requested - 1, and the tolerance is widened by the SD of d over the
# reference's replicates
on_target <- function(x, ref, grid, scenarios, tol, eq, model = "malariasimulation") {
  r <- function(x) {
    x <- x[x$scenario %in% scenarios & x$metric == "realised_eir" & x$band == "all", ]
    x$r <- x$value / grid$EIR[match(x$scenario, grid$scenario)] - 1
    a <- stats::aggregate(x["r"], x["scenario"], function(v) c(d = mean(v), sd = stats::sd(v), n = length(v)))
    data.frame(scenario = a$scenario, d = a$r[, "d"], sd = a$r[, "sd"], n = a$r[, "n"])
  }
  s <- r(x); sr <- r(ref)
  equivalence(data.frame(scenario = s$scenario, model = model, d = s$d, se = s$sd / sqrt(s$n), df = s$n - 1,
                         noise = sr$sd[match(s$scenario, sr$scenario)]), tol, eq$level, eq$noise_margin)
}

#' Most recent labels of a model under data/
#'
#' The most recent label holding the whole grid, followed by any more recent label
#' that holds only some grid groups (`groups` in its `meta.yml`), oldest first, whose
#' rows replace those groups' (see [read_label()]). For magenta, only labels holding
#' runs in `config`: "default" for magenta as it is, or a configuration in
#' `params.yml` magenta_configs.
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
  full <- vapply(meta, function(m) is.null(m$groups), TRUE)
  if (!any(full)) if (must) stop("no ", model, " runs under data/") else return(NA_character_)
  dates <- vapply(meta, function(m) as.character(m$date), "")
  o <- order(dates, decreasing = TRUE)
  base <- o[full[o]][1]
  # newer labels of some groups, the most recent for each group
  part <- o[!full[o] & dates[o] >= dates[base]]
  held <- character()
  for (i in part) {
    g <- unlist(meta[[i]]$groups)
    if (all(g %in% held)) part <- setdiff(part, i)
    held <- union(held, g)
  }
  basename(d[c(base, rev(part))])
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
    cov <- paste0(cov, sprintf(" (%s left out, malariasimulation off the requested EIR)", paste(off, collapse = ", ")))
  }
  sel <- function(x) x[x$scenario %in% have & x$metric %in% t$metric &
                       (if (is.null(t$band)) x$band == "all" else x$band %in% t$band), ]
  if (t$type %in% c("equivalence", "spread") && !(nrow(sel(dat$cand)) && nrow(sel(dat$ref)))) {
    return(list(status = "untested", measured = "metric not in the stored runs", cells = NULL))
  }
  eq <- dat$eq
  pooled <- function(v) sprintf("pooled %s (%s to %s), tau %.1f%%", pct(v$d), pct(v$lo), pct(v$hi), 100 * v$tau)
  pts <- function(x) sprintf("%+.1f points", 100 * x)
  r <- switch(t$type,
    target = {
      x <- rbind(on_target(dat$cand, dat$ref, dat$grid, have, t$tol, eq, "magenta"),
                 on_target(dat$ref, dat$ref, dat$grid, have, t$tol, eq, "malariasimulation"))
      x <- x[order(match(x$scenario, have)), ]
      v <- claim_verdict(x[x$model == "magenta", ], t$tol, eq$level)
      n_on <- function(m) sum(x$verdict[x$model == m] == "equivalent")
      miss <- x[x$verdict != "equivalent", ]
      who <- ifelse(miss$model == "magenta", dat$name, "malariasimulation")
      left <- intersect(have, dat$off_target)
      list(status = v$status, pool = v, cells = x,
           measured = sprintf("%s; on target in %d of %d scenarios in %s and %d in malariasimulation%s%s",
                              pooled(v), n_on("magenta"), length(have), dat$name, n_on("malariasimulation"),
                              if (nrow(miss)) paste0("; not shown to be in ", paste(sprintf("%s (%s %s)", miss$scenario, who, pct(miss$d)), collapse = ", ")) else "",
                              if (length(left)) paste0("; malariasimulation off target in ", paste(left, collapse = ", "),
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
      x <- equivalence(x, t$tol, eq$level, eq$noise_margin)
      v <- claim_verdict(x, t$tol, eq$level)
      r <- outside_rates(m, mc)
      w <- which.max(abs(x$d))
      where <- paste(c(if (length(t$metric) > 1) x$metric[w], if (!is.null(t$band)) x$band[w], x$scenario[w]),
                     collapse = ", ")
      list(status = v$status, pool = v, cells = x,
           measured = sprintf(paste("%s; equivalent in %d of %d cells (%d with the tolerance widened to malariasimulation's",
                                    "replicate SD), different in %d (%d with Bonferroni intervals); largest %s at %s;",
                                    "a %s run is outside malariasimulation's replicate band in %.0f%% of cells,",
                                    "a malariasimulation run in %.0f%%"),
                              pooled(v), sum(x$verdict == "equivalent"), nrow(x), sum(x$widened),
                              sum(x$verdict == "different"), v$n_diff_adj, pct(x$d[w]), where, dat$name,
                              100 * mean(r$candidate), 100 * mean(r$held_out)))
    },
    reduction = {
      # each replicate's reduction from the years in pre to the years in post; a cell is
      # magenta's mean reduction minus malariasimulation's, in points
      rd <- function(ts) reduction(ts[ts$scenario %in% have & ts$metric %in% t$metric, ], t$pre, t$post, by_rep = TRUE)
      x <- equivalence(compare_cells(rd(dat$ts), rd(dat$ts_ref), absolute = TRUE), t$tol, eq$level, eq$noise_margin)
      x$points <- TRUE
      v <- claim_verdict(x, t$tol, eq$level)
      w <- which.max(abs(x$d))
      list(status = v$status, pool = v, cells = x,
           measured = sprintf(paste("pooled %s (%s to %s), tau %.1f points; equivalent in %d of %d cells, different in %d",
                                    "(%d with Bonferroni intervals); largest %s, %s at %s: %.1f%% against %.1f%%"),
                              pts(v$d), pts(v$lo), pts(v$hi), 100 * v$tau, sum(x$verdict == "equivalent"), nrow(x),
                              sum(x$verdict == "different"), v$n_diff_adj, pts(x$d[w]), x$metric[w], x$scenario[w],
                              100 * x$mean_cand[w], 100 * x$mean_ref[w]))
    },
    spread = {
      x <- spread_ratio(compare_cells(sel(dat$cand), sel(dat$ref)))
      p <- spread_pool(x, unlist(t$bounds), eq$level)
      list(status = p$status, cells = x,
           pool = list(d = p$ratio - 1, lo = p$lo - 1, hi = p$hi - 1, underpowered = p$underpowered),
           measured = sprintf("SD ratio %.2f (%.0f%% CI %.2f to %.2f), bounds %.2f to %.2f; single cells %.2f to %.2f, outside their 95%% interval in %d of %d",
                              p$ratio, 100 * eq$level, p$lo, p$hi, t$bounds[[1]], t$bounds[[2]],
                              min(x$ratio), max(x$ratio), sum(!x$inside), nrow(x)))
    },
    drift = {
      h <- function(ts) window_halves(ts[ts$scenario %in% have & ts$metric %in% t$metric, ])
      hc <- h(dat$ts); hr <- h(dat$ts_ref)
      x <- compare_cells(hc[hc$band == "ratio", ], hr[hr$band == "ratio", ])
      d2 <- compare_cells(hc[hc$band != "ratio", ], hr[hr$band != "ratio", ])
      at <- function(band) d2$d[d2$band == band][match(paste(x$scenario, x$metric), paste(d2$scenario, d2$metric)[d2$band == band])]
      x$d_first <- at("first"); x$d_second <- at("second")
      x <- equivalence(x, t$tol, eq$level, eq$noise_margin)
      v <- claim_verdict(x, t$tol, eq$level)
      w <- which.max(abs(x$d))
      list(status = v$status, pool = v, cells = x,
           measured = sprintf("%s; the difference the same in both halves of the window in %d of %d cells, changed in %d (%d with Bonferroni intervals); largest change %s (%s, %s: %s then %s)",
                              pooled(v), sum(x$verdict == "equivalent"), nrow(x), sum(x$verdict == "different"),
                              v$n_diff_adj, pct(x$d[w]), x$metric[w], x$scenario[w], pct(x$d_first[w]), pct(x$d_second[w])))
    },
    report = {
      x <- merge(reduction(dat$ts[dat$ts$scenario %in% have & dat$ts$metric %in% t$metric, ], t$pre, t$post),
                 reduction(dat$ts_ref[dat$ts_ref$scenario %in% have & dat$ts_ref$metric %in% t$metric, ], t$pre, t$post),
                 by = c("scenario", "metric"), suffixes = c("_cand", "_ref"))
      x$diff <- x$reduction_cand - x$reduction_ref
      w <- which.max(abs(x$diff))
      list(status = "reported", cells = x,
           measured = sprintf(paste("reductions in %s are %+.0f to %+.0f percentage points from malariasimulation's",
                                    "over %d cells; furthest for %s at %s, %.0f%% against %.0f%%"),
                              dat$name, 100 * min(x$diff), 100 * max(x$diff), nrow(x), x$metric[w], x$scenario[w],
                              100 * x$reduction_cand[w], 100 * x$reduction_ref[w]))
    },
    runtime = {
      # a test can name its own malariasimulation configuration
      rr <- if (is.null(t$config)) dat$runs_ref else dat$runs_all[dat$runs_all$config %in% t$config, ]
      rc <- dat$runs_cand
      if (isTRUE(dat$self)) rc <- rc[rc$config %in% rr$config, ]
      f <- function(r) stats::aggregate(r["elapsed_min"], r["scenario"], mean)
      x <- merge(f(rc[rc$scenario %in% have, ]), f(rr[rr$scenario %in% have, ]), by = "scenario", suffixes = c("_cand", "_ref"))
      x$ratio <- x$elapsed_min_cand / x$elapsed_min_ref
      x$ok <- x$ratio <= t$max_ratio
      list(status = if (all(x$ok)) "pass" else "fail", cells = x,
           measured = sprintf("%s takes %.2fx to %.2fx the time of malariasimulation with %s; %.0f to %.0f min against %.0f to %.0f",
                              dat$name, min(x$ratio), max(x$ratio), CONFIGS[[unique(rr$config)]],
                              min(x$elapsed_min_cand), max(x$elapsed_min_cand),
                              min(x$elapsed_min_ref), max(x$elapsed_min_ref)))
    })
  status <- r$status
  # a claim set open by hand is about magenta, not malariasimulation against itself
  if (identical(cl$status, "open") && status == "pass" && !isTRUE(dat$self)) status <- "open"
  list(status = status, measured = paste0(r$measured, cov), cells = r$cells, pool = r$pool)
}

# mean over replicates of the relative reduction from the years in `pre` to the
# years in `post`, per scenario and metric (by_rep: per replicate, as reps rows)
reduction <- function(ts, pre, post, by_rep = FALSE) {
  m <- function(w) {
    x <- ts[ts$year > w[1] & ts$year < w[2], ]
    stats::aggregate(x["value"], x[c("scenario", "metric", "rep")], mean)
  }
  x <- merge(m(pre), m(post), by = c("scenario", "metric", "rep"), suffixes = c("_pre", "_post"))
  x$reduction <- 1 - x$value_post / x$value_pre
  if (by_rep) return(data.frame(x[c("scenario", "metric", "rep")], band = "all", value = x$reduction))
  stats::aggregate(x["reduction"], x[c("scenario", "metric")], mean)
}
