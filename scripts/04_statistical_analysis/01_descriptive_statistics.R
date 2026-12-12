# Estadística descriptiva de las variables del estudio.

library(tidyverse)

# Directorio de trabajo: carpeta principal del proyecto.
PROJECT_DIR <- "~/YOUR_STUDY"

# Importar metadatos.
metadata <- read.delim(
  file.path(PROJECT_DIR, "data", "metadata.tsv"),
  check.names = FALSE,
  stringsAsFactors = FALSE
)

# Crear carpeta de resultados.
dir.create(
  file.path(PROJECT_DIR, "results", "descriptive"),
  recursive = TRUE,
  showWarnings = FALSE
)

# Resumen de variables categóricas.
categorical_summary <- metadata %>%
  select(where(~ is.character(.x) || is.factor(.x))) %>%
  pivot_longer(
    cols = everything(),
    names_to = "Variable",
    values_to = "Category"
  ) %>%
  count(Variable, Category, name = "Frequency") %>%
  group_by(Variable) %>%
  mutate(Percentage = 100 * Frequency / sum(Frequency)) %>%
  ungroup()

write.csv(
  categorical_summary,
  file.path(PROJECT_DIR, "results", "descriptive", "categorical_summary.csv"),
  row.names = FALSE
)
