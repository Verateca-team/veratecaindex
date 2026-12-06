\name{verateca_index}
\alias{verateca_index}
\title{Read the Verateca Ingredient Index}
\description{Read the English ingredient index from The Verateca Table, General Edition 1.0.}
\usage{verateca_index(short = FALSE)}
\arguments{
  \item{short}{Use \code{TRUE} for the short edition of 111 ingredients. The default returns all 312 entries.}
}
\value{
  A data frame with five columns: \code{ingredient_id} (a stable key),
  \code{table_number} (the number printed on the tile), \code{name} (the English name),
  \code{group} (the group code), and \code{in_short_edition} (1 for a short-edition entry, 0 otherwise).
}
\source{
  \href{https://verateca.com/ingredients/table}{The Verateca Table} and
  \href{https://doi.org/10.5281/zenodo.24544456}{General Edition 1.0}.
  CC BY 4.0 applies to Verateca's original compilation. Third-party materials retain
  their own rights, licences and attributions.
}
\examples{
index <- verateca_index(short = TRUE)
index[index$ingredient_id == "peppermint", c("table_number", "name")]
}
