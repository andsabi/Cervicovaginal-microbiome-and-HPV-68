# Data export

This directory contains scripts for exporting QIIME 2 artifacts into formats suitable for downstream analysis, visualization, and data inspection.

## Scripts

| Script | Description |
|---|---|
| `01_export_feature_table.sh` | Exports the feature table from QIIME 2 to a tabular format. |
| `02_export_taxonomy.sh` | Exports taxonomic assignments. |
| `03_export_representative_sequences.sh` | Exports representative ASV sequences. |
| `04_export_distance_matrices.sh` | Exports beta diversity distance matrices. |

## Input data

The scripts require QIIME 2 artifacts generated during the bioinformatics workflow, including:

- Feature tables (`.qza`).
- Taxonomic classification artifacts (`.qza`).
- Representative sequences (`.qza`).
- Beta diversity distance matrices (`.qza`).

## Output formats

Depending on the artifact, exported files may include:

- TSV files containing feature counts.
- TSV files containing taxonomic assignments.
- FASTA files containing representative sequences.
- TSV files containing distance matrices.

## Usage

Update the input and output paths according to the directory structure of the project before executing the scripts.

## Note

Exported files are intended for downstream statistical analysis in R and for inspection of QIIME 2 results. Exporting an artifact does not modify the original QIIME 2 data.
