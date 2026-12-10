#' Add logarithmic variables for a Cobb-Douglas frontier
#'
#' Takes the natural logarithm of the requested numeric columns and returns
#' the input data frame with the new columns appended.
#'
#' @param data A data frame.
#' @param vars Character vector with the names of the numeric columns to log.
#' @param suffix Character string prepended to each new column name. Defaults
#'   to "ln_".
#' @return The input data frame with one additional column per element of vars.
#' @examples
#' df <- data.frame(output = c(120, 340), labour = c(50, 80))
#' add_logs(df, c("output", "labour"))
#' @export
add_logs <- function(data, vars, suffix = "ln_") {
  if (!is.data.frame(data)) stop('`data` must be a data frame')
  if (!is.character(vars) || length(vars) == 0L) stop('`vars` must be a character vector of column names')
  missing_cols <- setdiff(vars, names(data))
  if (length(missing_cols) > 0L) stop(sprintf('Column(s) not found in `data`: %s', paste(missing_cols, collapse = ', ')))
  non_numeric <- vars[!vapply(data[vars], is.numeric, logical(1))]
  if (length(non_numeric) > 0L) stop(sprintf('Column(s) are not numeric: %s', paste(non_numeric, collapse = ', ')))
  for (v in vars) {
    new_col <- paste0(suffix, v)
    if (new_col %in% names(data)) next
    data[[new_col]] <- log(data[[v]])
  }
  data
}
