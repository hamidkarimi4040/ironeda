\name{missing_report}
\alias{missing_report}
\title{Report missing values for every column}
\usage{
missing_report(data, digits = 1)
}
\arguments{
\item{data}{A data frame.}

\item{digits}{Number of decimal places used for the percentage of missing
values. Defaults to 1.}
}
\value{
A data frame with the columns \code{variable}, \code{type},
\code{n_total}, \code{n_missing} and \code{pct_missing}, ordered by
decreasing \code{n_missing}.
}
\description{
Produces one row per column of a data frame describing how much data is
missing, and returns the rows ordered from the most to the least incomplete
column. This is usually the first step of an exploratory data analysis.
}
\examples{
df <- data.frame(a = c(1, NA, 3), b = c("x", "y", "z"))
missing_report(df)
}
