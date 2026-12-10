test_that("describe_numeric returns the expected statistics", {
  df <- data.frame(x = c(1, 2, 3, 4, 5))
  out <- describe_numeric(df, "x")
  expect_equal(nrow(out), 1)
  expect_equal(out$n, 5)
  expect_equal(out$missing, 0)
  expect_equal(out$mean, 3)
  expect_equal(out$median, 3)
  expect_equal(out$min, 1)
  expect_equal(out$max, 5)
})

test_that("describe_numeric ignores missing values", {
  df <- data.frame(x = c(1, 2, NA, 4))
  out <- describe_numeric(df, "x")
  expect_equal(out$n, 3)
  expect_equal(out$missing, 1)
  expect_equal(out$missing_pct, 25)
  expect_equal(out$mean, round(7 / 3, 2))
  expect_equal(out$median, 2)
})

test_that("describe_numeric handles a column that is entirely missing", {
  df <- data.frame(x = c(NA_real_, NA_real_))
  out <- describe_numeric(df, "x")
  expect_equal(out$n, 0)
  expect_equal(out$missing, 2)
  expect_true(is.na(out$mean))
})

test_that("describe_numeric validates its input", {
  df <- data.frame(x = 1:3, y = letters[1:3])
  expect_error(describe_numeric("not a data frame", "x"))
  expect_error(describe_numeric(df, "nope"))
  expect_error(describe_numeric(df, "y"))
  expect_error(describe_numeric(df, c("x", "y")))
})

test_that("describe_numeric works on the real iron firm dataset when present", {
  path <- file.path("..", "..", "..", "irondata", "iron_clean.csv")
  skip_if_not(file.exists(path), "real dataset not available")
  iron <- utils::read.csv(path, fileEncoding = "UTF-8")
  out <- describe_numeric(iron, "utilization_pct")
  expect_equal(out$n, 52)
  expect_equal(out$missing, 0)
})
