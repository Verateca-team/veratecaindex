verateca_index <- function(short = FALSE) {
  if (!is.logical(short) || length(short) != 1L || is.na(short)) {
    stop("short must be TRUE or FALSE", call. = FALSE)
  }

  index <- utils::read.csv(
    system.file("extdata", "ingredient-index.csv", package = "veratecaindex", mustWork = TRUE),
    colClasses = c("character", "integer", "character", "character", "integer"),
    fileEncoding = "UTF-8",
    na.strings = NULL
  )
  if (short) {
    index <- index[index$in_short_edition == 1L, , drop = FALSE]
    row.names(index) <- NULL
  }
  index
}
