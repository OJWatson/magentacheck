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

test_that("agrees allows tolerance plus noise", {
  expect_true(agrees(0.03, 0.006, 0.02))     # 0.03 <= 0.02 + 1.96 * 0.006
  expect_false(agrees(0.03, 0.004, 0.02))
  expect_true(agrees(-0.01, 0, 0.02))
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
