
# 10_cst_analysis.R
# Cervicovaginal Community State Types (CST) analysis

library(tidyverse)

# Input file
metadata_file <- "data/metadata.tsv"

# Output directory
output_dir <- "results/cst_analysis"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# Import metadata
metadata <- read_tsv(metadata_file, show_col_types = FALSE)

# Expected columns:
# sample-id, VPH_68, CST

# Remove samples without CST classification
cst_data <- metadata %>%
  filter(!is.na(CST), CST != "")

# Overall CST distribution
cst_frequency <- cst_data %>%
  count(CST, name = "Frequency") %>%
  mutate(
    Percentage = Frequency / sum(Frequency) * 100
  ) %>%
  arrange(desc(Frequency))

# CST distribution by VPH-68 status
cst_by_vph <- cst_data %>%
  count(VPH_68, CST, name = "Frequency") %>%
  group_by(VPH_68) %>%
  mutate(
    Percentage = Frequency / sum(Frequency) * 100
  ) %>%
  ungroup()

# Export tables
write_csv(
  cst_frequency,
  file.path(output_dir, "cst_frequency.csv")
)

write_csv(
  cst_by_vph,
  file.path(output_dir, "cst_distribution_by_vph68.csv")
)

# Plot overall CST distribution
p1 <- ggplot(
  cst_frequency,
  aes(x = reorder(CST, -Frequency), y = Frequency)
) +
  geom_col() +
  labs(
    title = "Cervicovaginal CST distribution",
    x = "Community State Type",
    y = "Number of samples"
  ) +
  theme_classic()

ggsave(
  file.path(output_dir, "cst_frequency.png"),
  plot = p1,
  width = 7,
  height = 5,
  dpi = 300
)

# Plot CST distribution by VPH-68 status
p2 <- ggplot(
  cst_by_vph,
  aes(x = factor(VPH_68), y = Percentage, fill = CST)
) +
  geom_col(position = "stack") +
  labs(
    title = "CST distribution according to VPH-68 status",
    x = "VPH-68 status",
    y = "Percentage of samples",
    fill = "CST"
  ) +
  theme_classic()

ggsave(
  file.path(output_dir, "cst_distribution_by_vph68.png"),
  plot = p2,
  width = 7,
  height = 5,
  dpi = 300
)

# Display results
print(cst_frequency)
print(cst_by_vph)
