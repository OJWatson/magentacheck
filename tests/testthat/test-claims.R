test_that("the register reads and every test type is known", {
  cl <- read_claims(test_path("../../claims.yml"))
  expect_gt(length(cl), 0)
  types <- vapply(cl, function(c) c$test$type, "")
  expect_true(all(types %in% magentacheck:::TEST_TYPES))
  band <- cl[types == "equivalence"]
  expect_true(all(vapply(band, function(c) is.numeric(c$test$tol), TRUE)))
})

test_that("read_claims rejects duplicates and open claims without notes", {
  f <- tempfile(fileext = ".yml")
  one <- list(id = "a", section = "s", claim = "c", criterion = "k", test = list(type = "pending", reason = "r"))
  yaml::write_yaml(list(one, one), f)
  expect_error(read_claims(f), "duplicate")
  yaml::write_yaml(list(c(one, status = "open")), f)
  expect_error(read_claims(f), "without a note")
})
