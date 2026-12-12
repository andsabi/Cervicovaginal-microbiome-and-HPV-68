# Comparación de diversidad alfa entre grupos.

library(tidyverse)

PROJECT_DIR <- "~/YOUR_STUDY"

DATA_DIR <- file.path(PROJECT_DIR, "data")
RESULTS_DIR <- file.path(PROJECT_DIR, "results", "alpha_diversity")
FIGURES_DIR <- file.path(PROJECT_DIR, "figures", "alpha_diversity")

dir.create(RESULTS_DIR, recursive = TRUE, showWarnings = FALSE)
dir.create(FIGURES_DIR, recursive = TRUE, showWarnings = FALSE)

# Importar metadatos.
metadata <- read.delim(
  file.path(DATA_DIR, "metadata.tsv"),
  check.names = FALSE,
  stringsAsFactors = FALSE
)

# Función para importar y analizar cada índice.
analyze_alpha <- function(file_name, index_name, output_name) {

  alpha_data <- read.delim(
    file.path(DATA_DIR, file_name),
    check.names = FALSE,
    stringsAsFactors = FALSE
  )

  # Unir los valores del índice con los metadatos.
  data <- inner_join(
    alpha_data,
    metadata,
    by = "sample-id"
  )

  # Comparación entre grupos.
  test_result <- kruskal.test(
    as.formula(paste(index_name, "~ VPH_68")),
    data = data
  )

  capture.output(
    test_result,
    file = file.path(RESULTS_DIR, paste0(output_name, "_kruskal.txt"))
  )

  # Gráfico de cajas.
  plot <- ggplot(data, aes(x = VPH_68, y = .data[[index_name]])) +
    geom_boxplot() +
    geom_jitter(width = 0.15, height = 0) +
    labs(
      x = "Estado de VPH-68",
      y = index_name,
      title = paste("Diversidad alfa:", index_name)
    ) +
    theme_classic()

  ggsave(
    file.path(FIGURES_DIR, paste0(output_name, ".png")),
    plot,
    width = 6,
    height = 5,
    dpi = 300
  )

  return(data.frame(
    Index = index_name,
    Statistic = unname(test_result$statistic),
    P_value = test_result$p.value
  ))
}

# Analizar los cuatro índices.
results <- bind_rows(
  analyze_alpha("shannon.tsv", "shannon", "shannon"),
  analyze_alpha("faith_pd.tsv", "faith_pd", "faith_pd"),
  analyze_alpha("observed_features.tsv", "observed_features", "observed_features"),
  analyze_alpha("evenness.tsv", "evenness", "evenness")
)

write.csv(
  results,
  file.path(RESULTS_DIR, "alpha_diversity_statistics.csv"),
  row.names = FALSE
)
