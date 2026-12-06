library(veratecaindex)

full <- verateca_index()
short <- verateca_index(short = TRUE)

stopifnot(
  identical(names(full), c("ingredient_id", "table_number", "name", "group", "in_short_edition")),
  nrow(full) == 312L,
  nrow(short) == 111L,
  !anyNA(full),
  !anyDuplicated(full$ingredient_id),
  !anyDuplicated(full$table_number),
  length(unique(full$group)) == 9L,
  all(full$in_short_edition %in% c(0L, 1L)),
  identical(short$ingredient_id, full$ingredient_id[full$in_short_edition == 1L]),
  identical(short$table_number[short$ingredient_id == "peppermint"], 105L),
  inherits(try(verateca_index(short = NA), silent = TRUE), "try-error")
)
