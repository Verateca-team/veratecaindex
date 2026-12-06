# The Verateca Table — Periodic Table of Supplements

The Verateca Table is a periodic table of supplements. This R package reads its English ingredient index. Get all 312 entries across nine groups or the short edition of 111. Each entry has a stable ingredient ID and the number printed on its tile.

![The short Verateca Table with the Peppermint tile highlighted](https://verateca.com/press/the-verateca-table.png)

```r
library(veratecaindex)

index <- verateca_index(short = TRUE)
index[index$ingredient_id == "peppermint", c("table_number", "name")]
```

Use the returned number, 105, to find the Peppermint tile in the [interactive Table](https://verateca.com/ingredients/table). Download the source CSV and JSON files from [General Edition 1.0](https://doi.org/10.5281/zenodo.24544456).

CC BY 4.0 applies to Verateca’s original compilation. Third-party materials retain their own rights, licences and attributions. The MIT license applies to the package code.
