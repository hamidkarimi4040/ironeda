\name{add_logs}
\alias{add_logs}
\title{Add logarithmic variables for a Cobb-Douglas frontier}
\usage{
add_logs(data, vars, suffix = "ln_")
}
\arguments{
\item{data}{A data frame.}

\item{vars}{Character vector with the names of the numeric columns to be
log-transformed.}

\item{suffix}{Character string prepended to each new column name. Defaults
to \code{"ln_"}.}
}
\value{
The input data frame with one additional column per element of \code{vars}.
}
\description{
In stochastic frontier analysis the Cobb-Douglas production function is
estimated in logarithms. This helper takes a data frame, takes the natural
logarithm of the requested numeric columns, and returns the input data frame
with the new columns appended.
}
\examples{
df <- data.frame(output = c(120, 340), labour = c(50, 80))
add_logs(df, c("output", "labour"))
}
