\name{freq_table}
\alias{freq_table}
\title{Build a frequency table for a categorical variable}
\usage{
freq_table(data, var, sort = TRUE, digits = 1)
}
\arguments{
\item{data}{A data frame.}

\item{var}{A single character string giving the name of a column in
\code{data}.}

\item{sort}{Logical. If \code{TRUE} (the default) rows are ordered from the
most to the least frequent value. If \code{FALSE} rows are ordered
alphabetically by value.}

\item{digits}{Number of decimal places used for the percentages. Defaults
to 1.}
}
\value{
A data frame with the columns \code{value}, \code{count}, \code{percent}
and \code{cum_percent}.
}
\description{
Counts how often each distinct value occurs in a column and reports the
count, the percentage of non-missing observations, and the cumulative
percentage. Missing values are excluded from the counts.
}
\examples{
df <- data.frame(province = c("Kabul", "Herat", "Kabul", "Balkh", "Kabul"))
freq_table(df, "province")
freq_table(df, "province", sort = FALSE)
}
