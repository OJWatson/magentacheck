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

#' Cell verdicts
#'
#' A cell agrees when the relative difference is within the tolerance once the
#' replicate noise is allowed for: `|d| <= tol + k * se`. With `k = 1.96` a cell
#' fails only when its 95% interval lies wholly outside `[-tol, tol]`.
#'
#' @param d,se Relative difference and its standard error, from [compare_cells()].
#' @param tol Tolerance on the relative difference (0.02 = 2%).
#' @param k Multiple of the standard error allowed for noise.
#' @export
agrees <- function(d, se, tol, k = SE_K) {
  abs(d) <= tol + k * se
}

#' @rdname agrees
#' @export
SE_K <- 1.96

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
