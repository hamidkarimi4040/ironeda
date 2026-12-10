test_that("freq_table counts values and computes percentages", {
  df <- data.frame(p = c("A", "B", "A", "A", "C"))
  out <- freq_table(df, "p")
  expect_equal(nrow(out), 3)
  expect_equal(out$value[1], "A")
  expect_equal(out$count[1], 3)
  expect_equal(out$percent[1], 60)
  expect_equal(sum(out$count), 5)
})

test_that("freq_table can sort alphabetically", {
  df <- data.frame(p = c("b", "a", "b"))
  out <- freq_table(df, "p", sort = FALSE)
  expect_equal(out$value, c("a", "b"))
})

test_that("freq_table excludes missing values from the counts", {
  df <- data.frame(p = c("A", NA, "A", "B"))
  out <- freq_table(df, "p")
  expect_equal(sum(out$count), 3)
  expect_equal(sum(out$percent), 100)
})

test_that("freq_table validates its input", {
  df <- data.frame(p = c("A", "B"))
  expect_error(freq_table(1:3, "p"))
  expect_error(freq_table(df, "nope"))
  expect_error(freq_table(data.frame(p = c(NA, NA)), "p"))
})

test_that("freq_table works on the real iron firm dataset when present", {
  path <- file.path("..", "..", "..", "irondata", "iron_clean.csv")
  skip_if_not(file.exists(path), "real dataset not available")
  iron <- utils::read.csv(path, fileEncoding = "UTF-8")
  out <- freq_table(iron, "province")
  expect_equal(sum(out$count), 52)
})
