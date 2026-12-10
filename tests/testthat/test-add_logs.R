test_that("add_logs appends log columns", {
  df <- data.frame(output = c(1, exp(1)), labour = c(10, 100))
  out <- add_logs(df, c("output", "labour"))
  expect_true("ln_output" %in% names(out))
  expect_true("ln_labour" %in% names(out))
  expect_equal(out$ln_output[2], 1)
  expect_equal(out$ln_labour[2], log(100))
})

test_that("add_logs keeps the original columns", {
  df <- data.frame(x = c(1, 2))
  out <- add_logs(df, "x")
  expect_equal(ncol(out), 2)
  expect_equal(out$x, c(1, 2))
})

test_that("add_logs does not duplicate existing log columns", {
  df <- data.frame(x = c(1, 2))
  once <- add_logs(df, "x")
  twice <- add_logs(once, "x")
  expect_equal(sum(grepl("^ln_x$", names(twice))), 1)
})

test_that("add_logs validates its input", {
  df <- data.frame(x = c(1, 2), y = c("a", "b"))
  expect_error(add_logs(1:3, "x"))
  expect_error(add_logs(df, c("x", "missing_col")))
  expect_error(add_logs(df, "y"))
  expect_error(add_logs(df, character(0)))
})
