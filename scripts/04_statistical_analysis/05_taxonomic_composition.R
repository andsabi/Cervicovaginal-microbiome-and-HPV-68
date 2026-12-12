# Preparación de la composición taxonómica para su representación gráfica.

library(tidyverse)

PROJECT_DIR <- "~/YOUR_STUDY"

DATA_DIR <- file.path(PROJECT_DIR, "data")
RESULTS_DIR <- file.path(PROJECT_DIR, "results", "taxonomic_composition")
FIGURES_DIR <- file.path(PROJECT_DIR, "figures", "taxonomic_composition")

dir.create(RESULTS_DIR, recursive = TRUE, showWarnings = FALSE)
dir.create(FIGURES_DIR, recursive = TRUE, showWarnings = FALSE)

# Importar tabla taxonómica.
taxonomy <- read.delim(
  file.path(DATA_DIR, "taxonomy.tsv"),
  check.names = FALSE,
  stringsAsFactors = FALSE
)

# Importar tabla de abundancias relativas.
abundance <- read.csv(
  file.path(PROJECT_DIR, "results", "relative_abundance", "relative_abundance.csv"),
  stringsAsFactors = FALSE
)

# Integrar información taxonómica y abundancias.
taxonomic_composition <- abundance %>%
  left_join(
    taxonomy,
    by = c("Taxon" = "Feature ID")
  )

# Exportar tabla integrada.
write.csv(
  taxonomic_composition,
  file.path(RESULTS_DIR, "taxonomic_composition.csv"),
  row.names = FALSE
)
