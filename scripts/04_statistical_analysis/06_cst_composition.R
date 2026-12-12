# Comparación de la composición bacteriana según los tipos de estado comunitario (CST).

library(tidyverse)

PROJECT_DIR <- "~/YOUR_STUDY"

DATA_DIR <- file.path(PROJECT_DIR, "data")
RESULTS_DIR <- file.path(PROJECT_DIR, "results", "cst")
FIGURES_DIR <- file.path(PROJECT_DIR, "figures", "cst")

dir.create(RESULTS_DIR, recursive = TRUE, showWarnings = FALSE)
dir.create(FIGURES_DIR, recursive = TRUE, showWarnings = FALSE)

# Importar datos de abundancia relativa.
abundance <- read.csv(
  file.path(PROJECT_DIR, "results", "relative_abundance", "relative_abundance.csv"),
  stringsAsFactors = FALSE
)

# Importar metadatos.
metadata <- read.delim(
  file.path(DATA_DIR, "metadata.tsv"),
  check.names = FALSE,
  stringsAsFactors = FALSE
)

# Integrar abundancias y CST.
cst_data <- abundance %>%
  left_join(
    metadata,
    by = c("Sample" = "sample-id")
  )

# Calcular abundancia relativa promedio por taxón y CST.
cst_summary <- cst_data %>%
  group_by(CST, Taxon) %>%
  summarise(
    Mean_relative_abundance = mean(Relative_abundance, na.rm = TRUE),
    .groups = "drop"
  )

# Exportar resultados.
write.csv(
  cst_summary,
  file.path(RESULTS_DIR, "cst_relative_abundance.csv"),
  row.names = FALSE
)

# Gráfico de composición bacteriana.
plot <- ggplot(
  cst_summary,
  aes(x = CST, y = Mean_relative_abundance, fill = Taxon)
) +
  geom_col(position = "fill") +
  labs(
    x = "Community State Type",
    y = "Relative abundance",
    fill = "Taxon"
  ) +
  theme_classic()

ggsave(
  file.path(FIGURES_DIR, "cst_composition.png"),
  plot,
  width = 9,
  height = 6,
  dpi = 300
)
