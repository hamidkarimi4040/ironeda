# ironeda

An R package of small exploratory data analysis helpers, developed for a
cross-sectional study of iron melting firms in Afghanistan.

Written as the final project of CS50's Introduction to Programming with R.

## Functions

- `describe_numeric(data, var)` — summary of a numeric variable
- `freq_table(data, var)` — frequency and percentage table for a categorical variable
- `missing_report(data)` — count and percentage of missing values per variable
- `add_logs(data, vars)` — adds natural-log variables for Cobb-Douglas frontier models

## Usage

```r
for (f in list.files("R", full.names = TRUE)) source(f)

iron <- data.frame(
  output      = c(120, 340, 560, 800),
  staff_total = c(40, 90, 120, 150),
  province    = c("Kabul", "Herat", "Nangarhar", "Kandahar")
)

describe_numeric(iron, "output")
freq_table(iron, "province")
missing_report(iron)
