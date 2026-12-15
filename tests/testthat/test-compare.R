reps <- function(model, values, metric = "x") {
  data.frame(scenario = "s", model = model, config = NA, rep = seq_along(values), seed = 1,
             metric = metric, band = "all", value = values)
}

test_that("compare_cells gives the relative difference and its SE", {
  x <- compare_cells(reps("magenta", c(1.01, 1.03)), reps("ms", c(0.99, 1.01)))
  expect_equal(x$d, 1.02 / 1 - 1)
  se <- 1.02 * sqrt((sd(c(1.01, 1.03)) / sqrt(2) / 1.02)^2 + (sd(c(0.99, 1.01)) / sqrt(2))^2)
  expect_equal(x$se, se)
})

test_that("compare_cells gives the plain difference when absolute", {
  x <- compare_cells(reps("magenta", c(0.51, 0.53)), reps("ms", c(0.49, 0.51)), absolute = TRUE)
  expect_equal(x$d, 0.02)
  expect_equal(x$se, sqrt(2 * sd(c(0.51, 0.53))^2 / 2))
  expect_equal(x$noise, sd(c(0.49, 0.51)))
})

test_that("the band is the median +/- 1.28 SD, widened by the tolerance", {
  ref <- cbind(c(0.9, 1, 1.1), c(1, 1, 1))
  expect_equal(replicate_band(ref)$lower, c(1 - 1.28 * 0.1, 1))
  expect_equal(replicate_band(ref, tol = 0.02)$upper, c(1 + 1.28 * 0.1 + 0.02, 1.02))
  expect_equal(outside_band(c(1.1, 1.03), ref, tol = 0.02), c(FALSE, TRUE))
})

test_that("held-out rates: an unbiased run falls outside as often as a bank run", {
  set.seed(1)
  ref <- matrix(rnorm(10 * 200, 1, 0.02), 10)
  r <- outside_rates(ref, matrix(rnorm(10 * 200, 1, 0.02), 10))
  expect_length(r$candidate, 10)
  expect_length(r$held_out, 10)
  expect_equal(mean(r$candidate), mean(r$held_out), tolerance = 0.3)
  expect_gt(min(outside_rates(ref, rep(1.04, 200))$candidate), max(r$held_out))
})

test_that("equivalence needs the CI inside the tolerance", {
  x <- data.frame(d = c(0, 0.015, 0.05, 0.01), se = c(0.002, 0.004, 0.002, 0.02))
  expect_equal(equivalence(x, 0.02)$verdict, c("equivalent", "undecided", "different", "undecided"))
})

test_that("spread_ratio flags unequal spread", {
  set.seed(1)
  x <- compare_cells(reps("magenta", rnorm(10, 1, 0.01)), reps("ms", rnorm(10, 1, 0.1)))
  expect_false(spread_ratio(x)$inside)
})

test_that("the cell CI uses Welch-Satterthwaite df", {
  cand <- c(0.9, 1.1, 1.0)
  ref <- c(0.95, 1.05, 1.0, 1.0, 0.98, 1.02)
  x <- compare_cells(reps("magenta", cand), reps("ms", ref))
  # with both means 1 the relative variances are the plain ones, so df is Welch's
  expect_equal(x$df, unname(t.test(cand, ref)$parameter))
  expect_equal(x$noise, sd(ref))
  e <- equivalence(x, 0.2)
  expect_equal(e$ci_hi - e$d, qt(0.95, x$df) * x$se)
})

test_that("a cell's tolerance widens to the reference's replicate SD", {
  x <- data.frame(d = c(0.1, 0.1), se = 0.01, df = 18, noise = c(0.01, 0.2))
  e <- equivalence(x, 0.05)
  expect_equal(e$tol_cell, c(0.05, 0.2))
  expect_equal(e$widened, c(FALSE, TRUE))
  expect_equal(e$verdict, c("different", "equivalent"))
  expect_equal(equivalence(x, 0.05, noise_margin = 0.2)$tol_cell, c(0.05, 0.05))
})

test_that("Paule-Mandel pooling on a toy example", {
  p <- pool_cells(c(0, 0.1), c(0.01, 0.01))
  # Q = 50 on 1 df, so tau^2 = (50 - 1) / (20000 - 10000)
  expect_equal(p$tau, sqrt(49 / 10000))
  expect_equal(p$d, 0.05)
  expect_equal(p$se, sqrt((0.01^2 + 0.0049) / 2))
  h <- pool_cells(rep(0.01, 4), rep(0.02, 4))
  expect_equal(h$tau, 0)
  expect_equal(h$se, 0.01)
  expect_equal(h$hi - h$d, qnorm(0.95) * 0.01)
})

test_that("claim verdicts are pass, fail or inconclusive", {
  cells <- function(d, se, tol = 0.05) equivalence(data.frame(d = d, se = se, df = 18), tol)
  expect_equal(claim_verdict(cells(rep(0.005, 8), 0.005), 0.05)$status, "pass")
  # the pooled CI wholly outside the tolerance
  expect_equal(claim_verdict(cells(rep(0.08, 8), 0.005), 0.05)$status, "fail")
  # one cell different even with a Bonferroni CI
  expect_equal(claim_verdict(cells(c(rep(0, 7), 0.2), 0.005), 0.05)$status, "fail")
  # one cell different only at the unadjusted level
  v <- claim_verdict(cells(c(rep(0, 7), 0.062), 0.005), 0.05)
  expect_equal(v$status, "inconclusive")
  expect_equal(v$n_diff_adj, 0)
  # a pattern between cells: tau above tol / 2
  v <- claim_verdict(cells(rep(c(-0.04, 0.04), 4), 0.005), 0.05)
  expect_gt(v$tau, 0.025)
  expect_equal(v$status, "inconclusive")
  expect_false(v$underpowered)
  # cells too noisy to tell
  v <- claim_verdict(cells(rep(0, 8), 0.1), 0.05)
  expect_equal(v$status, "inconclusive")
  expect_true(v$underpowered)
})

test_that("spread_pool pools the SD ratios with an F interval", {
  x <- data.frame(scenario = paste0("s", 1:8), n_cand = 10, n_ref = 10, ratio = 1)
  p <- spread_pool(x, c(0.8, 1.25))
  expect_equal(p$hi, 1 / sqrt(qf(0.05, 72, 72)))
  expect_equal(p$status, "pass")
  expect_equal(spread_pool(transform(x, ratio = 2), c(0.8, 1.25))$status, "fail")
  expect_equal(spread_pool(x[1, ], c(0.8, 1.25))$status, "inconclusive")
})

test_that("window_halves gives the ratio of the second half to the first", {
  yr <- seq(0.1, 9.9, 0.2)
  ts <- do.call(rbind, lapply(1:3, function(r) data.frame(scenario = "s", metric = "x", rep = r,
    year = yr, value = 100 + yr)))
  h <- window_halves(ts, c(4, 10))
  expect_equal(h$value[h$band == "ratio"], rep(mean(100 + yr[yr > 7 & yr < 10]) / mean(100 + yr[yr > 4 & yr < 7]), 3))
})
