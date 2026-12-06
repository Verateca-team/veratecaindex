# The Verateca Table — Periodic Table of Supplements

The Verateca Table is a free reference for the ingredients listed on dietary supplement labels. Its compact view covers 111 commonly used ingredients. The full edition covers 312 in nine groups. Select an ingredient to see the forms and safety information recorded for it, then follow the source to check the details. Both editions are available in English as open data on Zenodo.

![The compact Verateca Table with the Peppermint entry open](https://verateca.com/press/the-verateca-table.png)

## Install the R package

The [Conda package](https://anaconda.org/verateca/r-veratecaindex) includes the English ingredient index from General Edition 1.0.

```sh
conda create -n verateca-index -c verateca -c conda-forge r-veratecaindex=0.1.0
conda activate verateca-index
```

## Read and verify the index

Use the name or stable ID to look up an ingredient, then use its number to find the tile in the [interactive Verateca Table](https://verateca.com/ingredients/table).

```r
library(veratecaindex)

full <- verateca_index()
compact <- verateca_index(short = TRUE)
stopifnot(nrow(full) == 312L, nrow(compact) == 111L)

compact[compact$ingredient_id == "peppermint", c("table_number", "name")]
```

The result identifies tile 105, Peppermint. Each row has five fields.

| Field | Meaning |
| --- | --- |
| `ingredient_id` | Stable identifier shared by both editions. |
| `table_number` | Number displayed on the ingredient tile. |
| `name` | English ingredient name. |
| `group` | Group identifier from the published index. |
| `in_short_edition` | `1` for ingredients in the compact edition and `0` for the other entries. |

## Download the source data

[General Edition 1.0 on Zenodo](https://doi.org/10.5281/zenodo.24544456) includes CSV, JSON, a bibliography, and a data dictionary. CC BY 4.0 applies to Verateca’s original compilation. Third-party materials retain their own rights, licences and attributions. The MIT license applies to the package code.
