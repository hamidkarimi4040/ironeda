#' Build a frequency table for a categorical variable
#'
#' Counts how often each distinct value occurs in a column and reports the
#' count, the percentage of non-missing observations, and the cumulative
#' percentage.
#'
#' @param data A data frame.
#' @param var A single character string giving the name of a column.
#' @param sort Logical. If TRUE rows are ordered from most to least frequent.
#' @param digits Number of decimal places. Defaults to 1.
#' @return A data frame with value, count, percent and cum_percent.
#' @examples
#' df <- data.frame(province = c("Kabul", "Herat", "Kabul", "Balkh", "Kabul"))
#' freq_table(df, "province")
#' @export
freq_table <- function(data, var, sort = TRUE, digits = 1) {
  if (!is.data.frame(data)) stop('`data` must be a data frame')
  if (!is.character(var) || length(var) != 1) stop('`var` must be a single column name given as a string')
  if (!var %in% names(data)) stop(sprintf("Column '%s' was not found in `data`", var))
  x <- data[[var]]
  x <- x[!is.na(x)]
  if (length(x) == 0L) stop(sprintf("Column '%s' contains no non-missing values", var))
  values <- as.character(x)
  tab <- table(values)
  out <- data.frame(value = names(tab), count = as.integer(tab),
                    percent = round(100 * as.integer(tab) / sum(tab), digits))
  if (isTRUE(sort)) {
    out <- out[order(-out$count, out$value), , drop = FALSE]
  } else {
    out <- out[order(out$value), , drop = FALSE]
  }
  out$cum_percent <- round(cumsum(out$percent), digits)
  rownames(out) <- NULL
  out
}
