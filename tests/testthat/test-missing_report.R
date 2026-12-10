test_that("missing_report returns one row per column", {
  df <- data.frame(a = c(1, NA, 3), b = c("x", "y", "z"))
  out <- missing_report(df)
  expect_equal(nrow(out), 2)
  expect_true(all(c("variable", "type", "n_total", "n_missing", "pct_missing") %in% names(out)))
})

test_that("missing_report orders columns by number of missing values", {
  df <- data.frame(ok = 1:4, some = c(1, NA, 3, NA), all_na = c(NA, NA, NA, NA))
  out <- missing_report(df)
  expect_equal(out$variable[1], "all_na")
  expect_equal(out$n_missing[1], 4)
  expect_equal(out$pct_missing[1], 100)
})

test_that("missing_report reports zero for complete columns", {
  df <- data.frame(a = 1:3, b = 4:6)
  out <- missing_report(df)
  expect_true(all(out$n_missing == 0))
  expect_true(all(out$pct_missing == 0))
})

test_that("missing_report validates its input", {
  expect_error(missing_report(1:5))
  expect_error(missing_report(data.frame()))
})

test_that("missing_report works on the real iron firm dataset when present", {
  path <- file.path("..", "..", "..", "irondata", "iron_clean.csv")
  skip_if_not(file.exists(path), "real dataset not available")
  iron <- utils::read.csv(path, fileEncoding = "UTF-8")
  out <- missing_report(iron)
  expect_equal(nrow(out), ncol(iron))
  expect_true(all(out$n_total == 52))
})
