
# QIIME 2 analysis

This directory contains the scripts used for sequence denoising, taxonomic classification, phylogenetic reconstruction, and microbial diversity analysis.

The workflow was performed using QIIME 2 version 2024.10.

## Scripts

| Script | Description |
|---|---|
| `01_import_sequences.sh` | Imports paired-end FASTQ sequences into QIIME 2. |
| `02_dada2_denoising.sh` | Performs paired-end denoising and ASV inference using DADA2. |
| `03_taxonomic_classification.sh` | Assigns taxonomy to representative sequences using a pretrained classifier. |
| `04_phylogenetic_tree.sh` | Aligns representative sequences and constructs a phylogenetic tree. |
| `05_alpha_rarefaction.sh` | Generates alpha rarefaction curves. |
| `06_core_metrics.sh` | Computes alpha and beta diversity metrics. |
| `07_alpha_group_significance.sh` | Evaluates differences in alpha diversity between groups. |
| `08_beta_diversity_pcoa.sh` | Generates principal coordinates analyses from distance matrices. |
| `09_beta_group_significance.sh` | Tests differences in community composition using PERMANOVA. |
| `10_taxa_collapse_ancom.sh` | Collapses taxonomic features and performs ANCOM analyses. |

## Main parameters

### DADA2

- Forward truncation length: `280`
- Reverse truncation length: `270`
- Forward and reverse trim-left: `0`

The input sequences were processed using Cutadapt.

### Diversity analysis

- Alpha rarefaction maximum depth: `50000`
- Core metrics sampling depth: `30000`

The analyses included Shannon diversity, Faith's phylogenetic diversity, observed features, Pielou's evenness, Bray–Curtis dissimilarity, and UniFrac distances.

### Statistical analysis

PERMANOVA was used to evaluate differences in microbial community composition according to VPH-68 status and community state type (CST).

ANCOM was used for differential taxonomic abundance analysis.

## Input files

The workflow requires:

- Paired-end FASTQ files processed with Cutadapt.
- A QIIME 2 paired-end manifest.
- Sample metadata.
- A compatible pretrained taxonomic classifier.

Reference databases and classifiers are not included in this repository.

## Important note

File paths and classifier locations must be adapted to the user's computing environment. The scripts are provided as reproducible workflow examples and should be checked against the original analysis outputs before being used to reproduce the thesis results.
