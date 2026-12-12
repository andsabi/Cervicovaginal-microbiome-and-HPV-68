# Cálculo y representación de abundancias relativas.

library(tidyverse)

PROJECT_DIR <- "~/YOUR_STUDY"

DATA_DIR <- file.path(PROJECT_DIR, "data")
RESULTS_DIR <- file.path(PROJECT_DIR, "results", "relative_abundance")
FIGURES_DIR <- file.path(PROJECT_DIR, "figures", "relative_abundance")

dir.create(RESULTS_DIR, recursive = TRUE, showWarnings = FALSE)
dir.create(FIGURES_DIR, recursive = TRUE, showWarnings = FALSE)

# Importar tabla de abundancias.
abundance <- read.delim(
  file.path(DATA_DIR, "feature-table_clean.tsv"),
  check.names = FALSE,
  row.names = 1
)

# Convertir la tabla a formato largo.
abundance_long <- abundance %>%
  rownames_to_column("Taxon") %>%
  pivot_longer(
    cols = -Taxon,
    names_to = "Sample",
    values_to = "Abundance"
  )

# Calcular abundancia relativa por muestra.
relative_abundance <- abundance_long %>%
  group_by(Sample) %>%
  mutate(
    Relative_abundance = Abundance / sum(Abundance) * 100
  ) %>%
  ungroup()

# Exportar resultados.
write.csv(
  relative_abundance,
  file.path(RESULTS_DIR, "relative_abundance.csv"),
  row.names = FALSE
)
