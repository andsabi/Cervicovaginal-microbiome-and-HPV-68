# Statistical analysis

This directory contains R scripts for the statistical analysis and visualization of the cervicovaginal microbiome data.

The analyses were developed using R and packages including `tidyverse`, `ggplot2`, `vegan`, `phyloseq`, and `flextable`.

## Scripts

| Script | Description |
|---|---|
| `01_descriptive_statistics.R` | Summarizes study variables and sample characteristics. |
| `02_alpha_diversity.R` | Analyzes alpha diversity indices. |
| `03_beta_diversity.R` | Evaluates differences in microbial community structure. |
| `04_relative_abundance.R` | Calculates and summarizes relative taxonomic abundance. |
| `05_taxonomic_composition.R` | Describes the taxonomic composition of the samples. |
| `06_cst_composition.R` | Summarizes community state type (CST) distribution. |
| `07_relative_abundance_comparison.R` | Compares relative taxonomic abundance between groups. |
| `08_heatmap_taxa.R` | Generates heatmaps of selected bacterial taxa. |
| `09_pcoa_visualization.R` | Visualizes principal coordinate analysis results. |
| `10_cst_analysis.R` | Evaluates microbial community patterns according to CST. |

## Main analyses

The statistical workflow includes:

- Descriptive statistics of study variables.
- Alpha diversity comparisons using non-parametric tests.
- Beta diversity assessment using PERMANOVA and PERMDISP.
- Relative abundance and taxonomic composition summaries.
- CST distribution and community structure comparisons.
- PCoA and heatmap visualizations.

## Input data

The scripts use data exported from QIIME 2 and stored in:

`data/rstudio/data/`

Expected input files include:

- `metadata.tsv`
- `feature-table.tsv`
- `taxonomy.tsv`
- Alpha diversity metric tables.
- PCoA coordinate tables.

## Output

Statistical tables and figures are saved in the corresponding results directories.

## Reproducibility

File paths, input column names, and analysis parameters must be checked against the original project data before execution. The scripts should be interpreted as workflow documentation unless their outputs have been validated against the thesis results.
