#' Report missing values for every column
#'
#' Produces one row per column of a data frame describing how much data is
#' missing, ordered from the most to the least incomplete column.
#'
#' @param data A data frame.
#' @param digits Number of decimal places. Defaults to 1.
#' @return A data frame with variable, type, n_total, n_missing and pct_missing.
#' @examples
#' df <- data.frame(a = c(1, NA, 3), b = c("x", "y", "z"))
#' missing_report(df)
#' @export
missing_report <- function(data, digits = 1) {
  if (!is.data.frame(data)) stop('`data` must be a data frame')
  if (ncol(data) == 0L) stop('`data` has no columns')
  n_total <- nrow(data)
  n_missing <- vapply(data, function(x) sum(is.na(x)), integer(1))
  type <- vapply(data, function(x) class(x)[1], character(1))
  out <- data.frame(variable = names(data), type = unname(type), n_total = n_total,
                    n_missing = unname(n_missing),
                    pct_missing = round(100 * unname(n_missing) / n_total, digits))
  out <- out[order(-out$n_missing, out$variable), , drop = FALSE]
  rownames(out) <- NULL
  out
}
