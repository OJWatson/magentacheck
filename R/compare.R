#' Compare magenta replicates with the bank, cell by cell
#'
#' A cell is one scenario, metric and age band. Each side is summarised by the mean
#' and standard error over its replicates (each replicate is already a window mean).
#' The difference is relative, `d = magenta / reference - 1`, with a delta-method
#' standard error from both sides' between-replicate spread.
#'
#' @param cand,ref Rows of a `reps` table (see [read_label()]) for magenta and the
#'   reference (malariasimulation, parity config).
#' @return One row per cell: `scenario, metric, band, n_cand, n_ref, mean_cand,
#'   mean_ref, sd_cand, sd_ref, d, se`.
#' @export
compare_cells <- function(cand, ref) {
  key <- c("scenario", "metric", "band")
  s <- function(x) {
    a <- stats::aggregate(x["value"], x[key], function(v) c(n = sum(!is.na(v)), mean = mean(v, na.rm = TRUE),
                                                           sd = stats::sd(v, na.rm = TRUE)))
    data.frame(a[key], n = a$value[, "n"], mean = a$value[, "mean"], sd = a$value[, "sd"])
  }
  x <- merge(s(cand), s(ref), by = key, suffixes = c("_cand", "_ref"))
  names(x) <- sub("^(n|mean|sd)_(cand|ref)$", "\\1_\\2", names(x))
  R <- x$mean_cand / x$mean_ref
  x$d <- R - 1
  x$se <- abs(R) * sqrt((x$sd_cand / sqrt(x$n_cand) / x$mean_cand)^2 +
                        (x$sd_ref / sqrt(x$n_ref) / x$mean_ref)^2)
  x
}

#' Replicate band and held-out replicate rule
#'
#' The rule fleetcheck uses, with magenta's replicate mean as the candidate. Each
#' cell has a band from the bank's replicates: median +/- `k` SD (1.28 SD is the
#' 10-90% interval of a normal).
#'
#' No single replicate is inside every band (about a fifth of cells fall outside
#' by construction), so a claim is judged against what the bank's own replicates
#' do. Each replicate in turn is held out and scored against the band of the
#' others, which gives the share of cells a run of malariasimulation itself falls
#' outside. magenta is scored against the same bands, widened by the claim's
#' tolerance either side (the difference that would not matter in use), and passes
#' when it is outside in no greater a share of cells than the best held-out
#' replicate.
#'
#' @param ref Matrix of bank replicates, one row per replicate, one column per cell.
#' @param cand magenta's value in each cell (its mean over replicates).
#' @param tol Relative tolerance allowed to magenta (0.02 = 2% of the median), one
#'   value or one per cell.
#' @param k Half-width of the band in SD.
#' @return `outside_rates()`: `candidate` (magenta's share of cells outside, the
#'   median over the held-out bands) and `held_out` (each replicate's share).
#' @export
outside_rates <- function(ref, cand, tol = 0, k = BAND_K) {
  ref <- as.matrix(ref)
  stopifnot(length(cand) == ncol(ref), nrow(ref) >= 3)
  n <- seq_len(nrow(ref))
  list(candidate = stats::median(vapply(n, function(i) mean(outside_band(cand, ref[-i, , drop = FALSE], tol, k)), 0)),
       held_out = vapply(n, function(i) mean(outside_band(ref[i, ], ref[-i, , drop = FALSE], 0, k)), 0))
}

#' @rdname outside_rates
#' @param x Values to test, one per cell.
#' @export
outside_band <- function(x, ref, tol = 0, k = BAND_K) {
  b <- replicate_band(ref, tol, k)
  x < b$lower | x > b$upper
}

#' @rdname outside_rates
#' @export
replicate_band <- function(ref, tol = 0, k = BAND_K) {
  ref <- as.matrix(ref)
  md <- apply(ref, 2, stats::median)
  hw <- k * apply(ref, 2, stats::sd) + tol * abs(md)
  data.frame(centre = md, lower = md - hw, upper = md + hw)
}

#' @rdname outside_rates
#' @export
BAND_K <- 1.28

#' @rdname outside_rates
#' @export
SE_K <- 1.96

#' Replicates as a matrix
#'
#' @param x Rows of a `reps` table for one model.
#' @param cells Data frame of the cells wanted (`scenario, metric, band`).
#' @return Matrix with one row per replicate and one column per row of `cells`.
#' @export
rep_matrix <- function(x, cells) {
  key <- function(d) paste(d$scenario, d$metric, d$band, sep = "\r")
  reps <- sort(unique(x$rep))
  m <- matrix(NA_real_, length(reps), nrow(cells))
  x <- x[key(x) %in% key(cells), ]
  m[cbind(match(x$rep, reps), match(key(x), key(cells)))] <- x$value
  m
}

#' Between-replicate spread check
#'
#' Ratio of magenta's between-replicate SD to the reference's, with the two-sided
#' 95% interval for that ratio when both come from the same normal spread
#' (square root of an F quantile).
#'
#' @param x Output of [compare_cells()].
#' @export
spread_ratio <- function(x) {
  r <- x$sd_cand / x$sd_ref
  lo <- sqrt(stats::qf(0.025, x$n_cand - 1, x$n_ref - 1))
  hi <- sqrt(stats::qf(0.975, x$n_cand - 1, x$n_ref - 1))
  data.frame(x[c("scenario", "metric", "band")], ratio = r, lo = lo, hi = hi,
             inside = r >= lo & r <= hi)
}

#' Drift over the comparison window
#'
#' Per replicate, the least-squares slope of a metric over the window as a
#' percentage of its mean per year; then the mean and standard error over
#' replicates.
#'
#' @param ts Rows of a `timeseries` table for one model.
#' @export
window_drift <- function(ts, window = WINDOW) {
  ts <- ts[ts$year > window[1] & ts$year < window[2] & !is.na(ts$value), ]
  sl <- stats::aggregate(ts[c("year", "value")], ts[c("scenario", "metric", "rep")], identity,
                         simplify = FALSE)
  sl$slope <- mapply(function(y, v) 100 * stats::coef(stats::lm(v ~ y))[[2]] / mean(v), sl$year, sl$value)
  a <- stats::aggregate(sl["slope"], sl[c("scenario", "metric")],
                        function(v) c(mean = mean(v), se = stats::sd(v) / sqrt(length(v))))
  data.frame(a[c("scenario", "metric")], slope = a$slope[, "mean"], se = a$slope[, "se"])
}
