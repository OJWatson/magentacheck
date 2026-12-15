#' Compare magenta replicates with the bank, cell by cell
#'
#' A cell is one scenario, metric and age band. Each side is summarised by the mean
#' and standard error over its replicates (each replicate is already a window mean).
#' The difference is relative, `d = magenta / reference - 1`, with a delta-method
#' standard error from both sides' between-replicate spread and Welch-Satterthwaite
#' degrees of freedom. With `absolute = TRUE` it is the plain difference,
#' `d = magenta - reference`, for values that are already relative (a reduction).
#'
#' @param cand,ref Rows of a `reps` table (see [read_label()]) for magenta and the
#'   reference (malariasimulation, parity config).
#' @param absolute If TRUE, `d` is the difference of the means, not their ratio - 1.
#' @return One row per cell: `scenario, metric, band, n_cand, n_ref, mean_cand,
#'   mean_ref, sd_cand, sd_ref, d, se, df, noise`. `noise` is the reference's
#'   replicate SD on the scale of `d` (its coefficient of variation, or the SD itself
#'   when absolute).
#' @export
compare_cells <- function(cand, ref, absolute = FALSE) {
  key <- c("scenario", "metric", "band")
  s <- function(x) {
    a <- stats::aggregate(x["value"], x[key], function(v) c(n = sum(!is.na(v)), mean = mean(v, na.rm = TRUE),
                                                           sd = stats::sd(v, na.rm = TRUE)))
    data.frame(a[key], n = a$value[, "n"], mean = a$value[, "mean"], sd = a$value[, "sd"])
  }
  x <- merge(s(cand), s(ref), by = key, suffixes = c("_cand", "_ref"))
  names(x) <- sub("^(n|mean|sd)_(cand|ref)$", "\\1_\\2", names(x))
  if (absolute) {
    x$d <- x$mean_cand - x$mean_ref
    a <- x$sd_cand^2 / x$n_cand
    b <- x$sd_ref^2 / x$n_ref
    x$se <- sqrt(a + b)
  } else {
    R <- x$mean_cand / x$mean_ref
    x$d <- R - 1
    a <- (x$sd_cand / x$mean_cand)^2 / x$n_cand
    b <- (x$sd_ref / x$mean_ref)^2 / x$n_ref
    x$se <- abs(R) * sqrt(a + b)
  }
  # Welch-Satterthwaite df for that SE: a and b are each side's relative s^2 / n, and
  # the common factor R^2 cancels, so df = (a + b)^2 / (a^2 / (n_c - 1) + b^2 / (n_r - 1))
  x$df <- ifelse(a + b > 0, (a + b)^2 / (a^2 / (x$n_cand - 1) + b^2 / (x$n_ref - 1)), Inf)
  x$noise <- if (absolute) x$sd_ref else x$sd_ref / abs(x$mean_ref)
  x
}

#' Equivalence of magenta and malariasimulation in each cell
#'
#' A cell's tolerance is the claim's `tol`, widened to `noise_margin` times the
#' reference's replicate SD on the scale of `d` where that is larger (`noise`; the
#' coefficient of variation for a relative `d`, the SD itself for an absolute one): a
#' difference smaller than one malariasimulation run's spread is within its own
#' run-to-run variation. The cell is equivalent when the `level` confidence interval
#' of `d` (Welch t, `df`) lies inside +/- `tol_cell`, the two one-sided tests at
#' (1 - `level`) / 2. It differs when the interval lies wholly outside, and is
#' undecided otherwise.
#'
#' @param x Output of [compare_cells()]: `d`, `se`, and optionally `df` (Inf if
#'   absent) and `noise` (no widening if absent).
#' @param tol Relative tolerance (0.02 = 2%).
#' @param level Confidence level of the interval.
#' @param noise_margin Multiple of the reference's replicate SD the tolerance is
#'   widened to.
#' @return `x` with `tol_cell`, `widened`, `ci_lo`, `ci_hi` and `verdict`
#'   (equivalent, different, undecided).
#' @export
equivalence <- function(x, tol, level = 0.9, noise_margin = 1) {
  noise <- if (is.null(x$noise)) 0 else x$noise
  x$tol_cell <- pmax(tol, noise_margin * noise, na.rm = TRUE)
  x$widened <- x$tol_cell > tol
  k <- stats::qt(1 - (1 - level) / 2, if (is.null(x$df)) Inf else x$df)
  x$ci_lo <- x$d - k * x$se
  x$ci_hi <- x$d + k * x$se
  x$verdict <- ifelse(x$ci_lo >= -x$tol_cell & x$ci_hi <= x$tol_cell, "equivalent",
                      ifelse(x$ci_lo > x$tol_cell | x$ci_hi < -x$tol_cell, "different", "undecided"))
  x
}

#' Pool a claim's cells into one verdict
#'
#' `pool_cells()` is the Paule-Mandel random-effects mean of the cells' `d`, with
#' its standard error, `level` normal interval and `tau`, the SD of `d` between cells
#' beyond what their own standard errors explain.
#'
#' `claim_verdict()` is pass, fail or inconclusive:
#' - **fail** when the pooled interval is wholly outside +/- `tol`, or a cell is
#'   different with a Bonferroni interval over the claim's k cells
#'   (`qt(1 - (1 - level) / (2k), df)`) wholly outside +/- `tol_cell`;
#' - **pass** when the pooled interval is inside +/- `tol`, `tau <= tol / 2` (no
#'   pattern left between cells) and no cell is different at `level`;
#' - **inconclusive** otherwise, and underpowered when the median cell interval
#'   half-width is larger than the median `tol_cell`.
#'
#' @param d,se Cells' differences and standard errors.
#' @param x Output of [equivalence()] for the claim's cells.
#' @param tol The claim's tolerance.
#' @return A list: `d, se, lo, hi, tau`, and from `claim_verdict()` also `status`,
#'   `n_diff_adj` (cells different after Bonferroni) and `underpowered`.
#' @export
pool_cells <- function(d, se, level = 0.9) {
  k <- length(d)
  wmean <- function(tau2) { w <- 1 / (se^2 + tau2); sum(w * d) / sum(w) }
  # Paule-Mandel: tau^2 where the weighted residual sum of squares equals k - 1.
  # Unlike DerSimonian-Laird it isn't pulled to 0 when a few cells are near exact
  gap <- function(tau2) sum((d - wmean(tau2))^2 / (se^2 + tau2)) - (k - 1)
  # the gap falls with tau^2 and is below 0 by tau^2 = var(d)
  tau2 <- if (k > 1 && gap(0) > 0) stats::uniroot(gap, c(0, stats::var(d)), tol = 1e-12)$root else 0
  ws <- 1 / (se^2 + tau2)
  est <- sum(ws * d) / sum(ws)
  s <- sqrt(1 / sum(ws))
  z <- stats::qnorm(1 - (1 - level) / 2)
  list(d = est, se = s, lo = est - z * s, hi = est + z * s, tau = sqrt(tau2))
}

#' @rdname pool_cells
#' @export
claim_verdict <- function(x, tol, level = 0.9) {
  p <- pool_cells(x$d, x$se, level)
  kb <- stats::qt(1 - (1 - level) / (2 * nrow(x)), x$df %||% Inf)
  diff_adj <- x$d - kb * x$se > x$tol_cell | x$d + kb * x$se < -x$tol_cell
  status <- if (p$lo > tol || p$hi < -tol || any(diff_adj)) "fail" else
    if (p$lo >= -tol && p$hi <= tol && p$tau <= tol / 2 && !any(x$verdict == "different")) "pass" else "inconclusive"
  hw <- stats::median((x$ci_hi - x$ci_lo) / 2)
  c(p, list(status = status, n_diff_adj = sum(diff_adj),
            underpowered = status == "inconclusive" && hw > stats::median(x$tol_cell)))
}

# Settings of the equivalence rule from params.yml
eq_params <- function(root = mc_root()) {
  p <- yaml::read_yaml(file.path(root, "params.yml"))$equivalence
  list(level = p$level %||% 0.9, noise_margin = p$noise_margin %||% 1)
}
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
#' `spread_ratio()` is the ratio of magenta's between-replicate SD to the reference's
#' in each cell, with the two-sided 95% interval for that ratio when both come from
#' the same normal spread (square root of an F quantile).
#'
#' `spread_pool()` is the claim's verdict: the geometric mean of the cells' ratios,
#' with its `level` interval from the F distribution with the degrees of freedom of
#' all the scenarios' replicates. Metrics of one scenario come from the same runs, so
#' they add no degrees of freedom. The claim passes when the interval is inside
#' `bounds`, fails when it is wholly outside and is inconclusive otherwise
#' (underpowered when the interval is wider than the bounds).
#'
#' @param x Output of [compare_cells()]; for `spread_pool()`, of `spread_ratio()`.
#' @export
spread_ratio <- function(x) {
  r <- x$sd_cand / x$sd_ref
  lo <- sqrt(stats::qf(0.025, x$n_cand - 1, x$n_ref - 1))
  hi <- sqrt(stats::qf(0.975, x$n_cand - 1, x$n_ref - 1))
  data.frame(x[c("scenario", "metric", "band", "n_cand", "n_ref")], ratio = r, lo = lo, hi = hi,
             inside = r >= lo & r <= hi)
}

#' @rdname spread_ratio
#' @param bounds Lower and upper bounds on the SD ratio.
#' @param level Confidence level of the interval.
#' @return `spread_pool()`: a list with `ratio`, `lo`, `hi`, `status` and
#'   `underpowered`.
#' @export
spread_pool <- function(x, bounds, level = 0.9) {
  ns <- length(unique(x$scenario))
  nu_c <- ns * (stats::median(x$n_cand) - 1)
  nu_r <- ns * (stats::median(x$n_ref) - 1)
  r <- exp(mean(log(x$ratio)))
  a <- (1 - level) / 2
  lo <- r / sqrt(stats::qf(1 - a, nu_c, nu_r))
  hi <- r / sqrt(stats::qf(a, nu_c, nu_r))
  status <- if (lo >= bounds[1] && hi <= bounds[2]) "pass" else
    if (hi < bounds[1] || lo > bounds[2]) "fail" else "inconclusive"
  list(ratio = r, lo = lo, hi = hi, status = status,
       underpowered = status == "inconclusive" && hi / lo > bounds[2] / bounds[1])
}

#' Means over the two halves of the comparison window
#'
#' Per replicate, the mean of each whole-population metric over the first and the
#' second half of the window, and their ratio, second over first. [compare_cells()]
#' on the ratios gives how much magenta's difference from malariasimulation changes
#' between the halves, (1 + d_second) / (1 + d_first) - 1. Taking the ratio within
#' each run keeps the correlation between its two halves.
#'
#' @param ts Rows of a `timeseries` table for one model.
#' @return Rows like a `reps` table, with `band` first, second or ratio.
#' @export
window_halves <- function(ts, window = WINDOW) {
  ts <- ts[ts$year > window[1] & ts$year < window[2] & !is.na(ts$value), ]
  ts$second <- ts$year > mean(window)
  a <- stats::aggregate(ts["value"], ts[c("scenario", "metric", "rep", "second")], mean)
  x <- merge(a[!a$second, ], a[a$second, ], by = c("scenario", "metric", "rep"))
  h <- function(band, v) data.frame(x[c("scenario", "metric")], band = band, rep = x$rep, value = v)
  rbind(h("first", x$value.x), h("second", x$value.y), h("ratio", x$value.y / x$value.x))
}
