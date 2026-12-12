
# 07_relative_abundance_comparison.R
# Comparison of taxon relative abundance between VPH-68 groups

library(tidyverse)

# Input files
abundance_file <- "data/relative_abundance.csv"
metadata_file <- "data/metadata.tsv"

# Output directory
output_dir <- "results/relative_abundance_comparison"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# Import data
abundance <- read_csv(abundance_file, show_col_types = FALSE)
metadata <- read_tsv(metadata_file, show_col_types = FALSE)

# Expected columns:
# Abundance: Sample, Taxon, Relative_Abundance
# Metadata: sample-id, VPH_68

# Join abundance data with metadata
comparison_data <- abundance %>%
  left_join(
    metadata %>%
      select(`sample-id`, VPH_68),
    by = c("Sample" = "sample-id")
  ) %>%
  filter(!is.na(VPH_68))

# Compare each taxon between VPH-68 groups
wilcoxon_results <- comparison_data %>%
  group_by(Taxon) %>%
  summarise(
    n_groups = n_distinct(VPH_68),
    p_value = if (n_groups == 2) {
      tryCatch(
        wilcox.test(
          Relative_Abundance ~ VPH_68,
          exact = FALSE
        )$p.value,
        error = function(e) NA_real_
      )
    } else {
      NA_real_
    },
    .groups = "drop"
  ) %>%
  mutate(
    p_adjusted = p.adjust(p_value, method = "BH")
  ) %>%
  arrange(p_value)

# Export results
write_csv(
  wilcoxon_results,
  file.path(output_dir, "wilcoxon_relative_abundance.csv")
)

# Display results
print(wilcoxon_results)
