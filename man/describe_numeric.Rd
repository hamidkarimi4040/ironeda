\name{describe_numeric}
\alias{describe_numeric}
\title{Summarise a single numeric variable}
\usage{
describe_numeric(data, var, digits = 2)
}
\arguments{
\item{data}{A data frame.}

\item{var}{A single character string giving the name of a numeric column
in \code{data}.}

\item{digits}{Number of decimal places used for the rounded statistics.
Defaults to 2.}
}
\value{
A one-row data frame with the columns \code{variable}, \code{n},
\code{missing}, \code{missing_pct}, \code{mean}, \code{sd},
\code{median}, \code{min} and \code{max}.
}
\description{
Computes the number of valid observations, the number and percentage of
missing values, and the classical descriptive statistics (mean, standard
deviation, median, minimum and maximum) for one numeric column of a data
frame. Missing values are removed before the statistics are computed.
}
\examples{
df <- data.frame(production = c(120, 340, 560, NA, 800))
describe_numeric(df, "production")
}
