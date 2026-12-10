setwd("/workspaces/265801407/ironeda")
for (f in list.files("R", full.names = TRUE)) source(f)

iron <- data.frame(
  output          = c(120, 340, 560, 800),
  staff_total     = c(40, 90, 120, 150),
  capital_current = c(1e6, 2.5e6, 4e6, 6e6),
  province        = c("Kabul", "Herat", "Nangarhar", "Kandahar"),
  electricity     = c(2e6, 5e6, 8e6, 1.2e7)
)

cat("\n=========== 1. describe_numeric ===========\n")
print(describe_numeric(iron, "output"))

cat("\n=========== 2. freq_table ===========\n")
print(freq_table(iron, "province"))

cat("\n=========== 3. missing_report ===========\n")
print(missing_report(iron))

cat("\n=========== 4. add_logs ===========\n")
print(head(add_logs(iron, c("output", "staff_total", "capital_current")), 3))

cat("\n=========== 5. unit tests ===========\n")
library(testthat)
test_dir("tests/testthat")
