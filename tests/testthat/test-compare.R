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

test_that("window_drift recovers a known slope", {
  ts <- do.call(rbind, lapply(1:3, function(r) data.frame(scenario = "s", metric = "x", rep = r,
    year = seq(0.1, 9.9, 0.2), value = 100 + seq(0.1, 9.9, 0.2))))
  d <- window_drift(ts, c(4, 10))
  expect_equal(d$slope, 100 / mean(100 + seq(4.1, 9.9, 0.2)), tolerance = 1e-6)
})
