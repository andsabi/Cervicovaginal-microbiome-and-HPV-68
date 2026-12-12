
# 09_pcoa_visualization.R
# Principal Coordinates Analysis (PCoA)

library(tidyverse)
library(vegan)

# Input files
metadata_file <- "data/metadata.tsv"
bray_file <- "data/bray_curtis_distance.tsv"
weighted_file <- "data/weighted_unifrac_distance.tsv"
unweighted_file <- "data/unweighted_unifrac_distance.tsv"

# Output directory
output_dir <- "results/pcoa"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# Import metadata
metadata <- read_tsv(metadata_file, show_col_types = FALSE)

# Function to import a QIIME 2 distance matrix
read_distance_matrix <- function(file) {
  distance_data <- read_tsv(file, show_col_types = FALSE)

  distance_matrix <- distance_data %>%
    column_to_rownames(names(distance_data)[1]) %>%
    as.matrix()

  storage.mode(distance_matrix) <- "numeric"

  as.dist(distance_matrix)
}

# Function to calculate and plot PCoA
plot_pcoa <- function(distance_file, metadata, title, output_file) {

  distance <- read_distance_matrix(distance_file)

  ordination <- cmdscale(
    distance,
    k = 2,
    eig = TRUE
  )

  coordinates <- as.data.frame(ordination$points)
  coordinates$Sample <- rownames(ordination$points)

  colnames(coordinates)[1:2] <- c("PC1", "PC2")

  plot_data <- coordinates %>%
    left_join(
      metadata,
      by = c("Sample" = "sample-id")
    )

  variance <- ordination$eig / sum(ordination$eig[ordination$eig > 0]) * 100

  p <- ggplot(
    plot_data,
    aes(x = PC1, y = PC2, color = factor(VPH_68))
  ) +
    geom_point(size = 3) +
    labs(
      title = title,
      x = paste0("PC1 (", round(variance[1], 2), "%)"),
      y = paste0("PC2 (", round(variance[2], 2), "%)"),
      color = "VPH-68"
    ) +
    theme_classic()

  ggsave(
    output_file,
    plot = p,
    width = 7,
    height = 5,
    dpi = 300
  )
}

# Generate PCoA plots
plot_pcoa(
  bray_file,
  metadata,
  "PCoA - Bray-Curtis",
  file.path(output_dir, "pcoa_bray_curtis.png")
)

plot_pcoa(
  weighted_file,
  metadata,
  "PCoA - Weighted UniFrac",
  file.path(output_dir, "pcoa_weighted_unifrac.png")
)

plot_pcoa(
  unweighted_file,
  metadata,
  "PCoA - Unweighted UniFrac",
  file.path(output_dir, "pcoa_unweighted_unifrac.png")
)
