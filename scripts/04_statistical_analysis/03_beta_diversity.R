# Análisis de diversidad beta mediante PERMANOVA y PERMDISP.

library(tidyverse)
library(vegan)

PROJECT_DIR <- "~/YOUR_STUDY"

DATA_DIR <- file.path(PROJECT_DIR, "data")
RESULTS_DIR <- file.path(PROJECT_DIR, "results", "beta_diversity")

dir.create(RESULTS_DIR, recursive = TRUE, showWarnings = FALSE)

# Importar metadatos.
metadata <- read.delim(
  file.path(DATA_DIR, "metadata.tsv"),
  check.names = FALSE,
  stringsAsFactors = FALSE
)

# Establecer los identificadores de muestra como nombres de fila.
rownames(metadata) <- metadata$`sample-id`

# Función para importar matrices de distancia y realizar los análisis.
analyze_beta <- function(file_name, distance_name, grouping_variable) {

  distance_data <- read.delim(
    file.path(DATA_DIR, file_name),
    check.names = FALSE,
    row.names = 1,
    check.names = FALSE
  )

  distance_matrix <- as.matrix(distance_data)

  # Ordenar metadatos según las muestras de la matriz.
  common_samples <- intersect(
    rownames(distance_matrix),
    rownames(metadata)
  )

  distance_matrix <- distance_matrix[common_samples, common_samples]
  sample_metadata <- metadata[common_samples, , drop = FALSE]

  # Crear objeto de distancia.
  distance_object <- as.dist(distance_matrix)

  # PERMANOVA con 999 permutaciones.
  permanova <- adonis2(
    distance_object ~ sample_metadata[[grouping_variable]],
    permutations = 999
  )

  # PERMDISP.
  dispersion <- betadisper(
    distance_object,
    sample_metadata[[grouping_variable]]
  )

  permdisp <- permutest(
    dispersion,
    permutations = 999
  )

  # Guardar resultados.
  capture.output(
    permanova,
    file = file.path(
      RESULTS_DIR,
      paste0(distance_name, "_permanova_", grouping_variable, ".txt")
    )
  )

  capture.output(
    permdisp,
    file = file.path(
      RESULTS_DIR,
      paste0(distance_name, "_permdisp_", grouping_variable, ".txt")
    )
  )
}

# Ejecutar los análisis según el estado de VPH-68.
analyze_beta("bray_curtis_distance_matrix.tsv", "bray_curtis", "VPH_68")
analyze_beta("weighted_unifrac_distance_matrix.tsv", "weighted_unifrac", "VPH_68")
analyze_beta("unweighted_unifrac_distance_matrix.tsv", "unweighted_unifrac", "VPH_68")

# Evaluar la estructura bacteriana según CST con Bray-Curtis.
analyze_beta("bray_curtis_distance_matrix.tsv", "bray_curtis", "CST")
