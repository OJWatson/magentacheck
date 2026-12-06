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

#' Equivalence of magenta and malariasimulation in each cell
#'
#' A cell is equivalent when the 90% confidence interval of magenta's relative
#' difference from malariasimulation (from [compare_cells()]) lies inside +/- `tol`,
#' the two one-sided tests at 5%. It differs when the interval lies wholly outside,
#' and is undecided otherwise.
#'
#' @param x Output of [compare_cells()].
#' @param tol Relative tolerance (0.02 = 2%).
#' @return `x` with `ci_lo`, `ci_hi` and `verdict` (equivalent, different, undecided).
#' @export
equivalence <- function(x, tol) {
  x$ci_lo <- x$d - EQ_K * x$se
  x$ci_hi <- x$d + EQ_K * x$se
  x$verdict <- ifelse(x$ci_lo >= -tol & x$ci_hi <= tol, "equivalent",
                      ifelse(x$ci_lo > tol | x$ci_hi < -tol, "different", "undecided"))
  x
}

#' @rdname equivalence
#' @export
EQ_K <- stats::qnorm(0.95)

#' @rdname equivalence
#' @export
EQ_SHARE <- 0.9

#' Replicate band and held-out replicate rate
#'
#' fleetcheck's description of how often a single run falls outside the other
#' model's spread. Each cell has a band from the bank's replicates: median +/- `k`
#' SD (1.28 SD is the 10-90% interval of a normal). About a fifth of cells fall
#' outside by construction, so each bank replicate in turn is held out and scored
#' against the band of the others, which gives the share of cells a run of
#' malariasimulation itself falls outside. Each magenta replicate is scored against
#' the same held-out bands. At 100,000 people the band is narrow, so this rate shows
#' how detectable a difference is, not how large it is (see [equivalence()]).
#'
#' @param ref Matrix of bank replicates, one row per replicate, one column per cell.
#' @param cand Matrix of magenta replicates in the same cells (or one vector).
#' @param tol Relative widening of the band (0.02 = 2% of the median).
#' @param k Half-width of the band in SD.
#' @return `outside_rates()`: `candidate` (each magenta replicate's share of cells
#'   outside, averaged over the held-out bands) and `held_out` (each bank
#'   replicate's share).
#' @export
outside_rates <- function(ref, cand, tol = 0, k = BAND_K) {
  ref <- as.matrix(ref)
  cand <- if (is.matrix(cand)) cand else matrix(cand, 1)
  stopifnot(ncol(cand) == ncol(ref), nrow(ref) >= 3)
  n <- seq_len(nrow(ref))
  bands <- lapply(n, function(i) replicate_band(ref[-i, , drop = FALSE], tol, k))
  out <- function(x, b) mean(x < b$lower | x > b$upper, na.rm = TRUE)
  list(candidate = vapply(seq_len(nrow(cand)), function(j) mean(vapply(bands, function(b) out(cand[j, ], b), 0)), 0),
       held_out = vapply(n, function(i) out(ref[i, ], bands[[i]]), 0))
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
