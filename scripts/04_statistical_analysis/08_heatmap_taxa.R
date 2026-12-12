
# 08_heatmap_taxa.R
# Heatmap of taxa detected in at least 20% of samples

library(tidyverse)
library(pheatmap)

# Input file
abundance_file <- "data/relative_abundance.csv"

# Output directory
output_dir <- "results/heatmap"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# Import relative abundance data
abundance <- read_csv(abundance_file, show_col_types = FALSE)

# Expected columns:
# Sample, Taxon, Relative_Abundance

# Identify taxa detected in at least 20% of samples
prevalence <- abundance %>%
  group_by(Taxon) %>%
  summarise(
    prevalence = mean(Relative_Abundance > 0, na.rm = TRUE),
    .groups = "drop"
  )

selected_taxa <- prevalence %>%
  filter(prevalence >= 0.20) %>%
  pull(Taxon)

# Filter selected taxa
heatmap_data <- abundance %>%
  filter(Taxon %in% selected_taxa) %>%
  select(Sample, Taxon, Relative_Abundance) %>%
  pivot_wider(
    names_from = Sample,
    values_from = Relative_Abundance,
    values_fill = 0
  )

# Convert to matrix
heatmap_matrix <- heatmap_data %>%
  column_to_rownames("Taxon") %>%
  as.matrix()

# Z-score transformation by taxon
heatmap_zscore <- t(scale(t(heatmap_matrix)))

# Replace undefined values with zero
heatmap_zscore[is.na(heatmap_zscore)] <- 0

# Export matrix
write.csv(
  heatmap_zscore,
  file.path(output_dir, "heatmap_zscore_matrix.csv")
)

# Generate heatmap
png(
  file.path(output_dir, "heatmap_taxa.png"),
  width = 1800,
  height = 1400,
  res = 200
)

pheatmap(
  heatmap_zscore,
  cluster_rows = TRUE,
  cluster_cols = TRUE,
  scale = "none",
  border_color = NA,
  main = "Taxa relative abundance (Z-score)"
)

dev.off()
