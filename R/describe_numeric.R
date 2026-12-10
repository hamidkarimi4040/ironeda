#' Summarise a single numeric variable
#'
#' Computes the number of valid observations, the number and percentage of
#' missing values, and the classical descriptive statistics for one numeric
#' column of a data frame. Missing values are removed before the statistics
#' are computed.
#'
#' @param data A data frame.
#' @param var A single character string giving the name of a numeric column.
#' @param digits Number of decimal places. Defaults to 2.
#' @return A one-row data frame with variable, n, missing, missing_pct,
#'   mean, sd, median, min and max.
#' @examples
#' df <- data.frame(production = c(120, 340, 560, NA, 800))
#' describe_numeric(df, "production")
#' @export
describe_numeric <- function(data, var, digits = 2) {
  if (!is.data.frame(data)) stop('`data` must be a data frame')
  if (!is.character(var) || length(var) != 1) stop('`var` must be a single column name given as a string')
  if (!var %in% names(data)) stop(sprintf("Column '%s' was not found in `data`", var))
  x <- data[[var]]
  if (!is.numeric(x)) stop(sprintf("Column '%s' is not numeric", var))
  n_total <- length(x)
  n_missing <- sum(is.na(x))
  x_ok <- x[!is.na(x)]
  if (length(x_ok) == 0L) {
    return(data.frame(variable = var, n = 0L, missing = n_missing, missing_pct = 100,
                      mean = NA_real_, sd = NA_real_, median = NA_real_,
                      min = NA_real_, max = NA_real_))
  }
  data.frame(variable = var, n = length(x_ok), missing = n_missing,
             missing_pct = round(100 * n_missing / n_total, digits),
             mean = round(mean(x_ok), digits), sd = round(stats::sd(x_ok), digits),
             median = round(stats::median(x_ok), digits),
             min = min(x_ok), max = max(x_ok))
}
