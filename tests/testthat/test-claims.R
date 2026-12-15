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

test_that("ms v ms splits the bank into odd and even replicates", {
  root <- test_path("../..")
  skip_if_not(dir.exists(file.path(root, "data")))
  ref <- latest_label("ms")
  cl <- read_claims(file.path(root, "claims.yml"))["realised-eir"]
  ev <- evaluate_claims(candidate = ref, reference = ref, claims = cl)
  x <- attr(ev, "cells")[["realised-eir"]]
  n <- max(read_label(ref)$rep)
  expect_equal(unique(x$n_cand), ceiling(n / 2))
  expect_equal(unique(x$n_ref), floor(n / 2))
  expect_true(ev$status %in% c("pass", "fail", "inconclusive"))
})

test_that("a label of some groups replaces those groups in the latest full label", {
  root <- test_path("../..")
  skip_if_not(dir.exists(file.path(root, "data")))
  l <- latest_label("ms")
  skip_if(length(l) < 2)
  sc <- label_scenarios(l[2], root)
  x <- read_label(l, "runs", root)
  expect_setequal(unique(x$label[x$scenario %in% sc]), l[2])
  expect_setequal(unique(x$label[!x$scenario %in% sc]), l[1])
})
