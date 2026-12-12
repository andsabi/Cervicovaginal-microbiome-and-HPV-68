
# Bioinformatics scripts

This directory contains scripts and templates for the bioinformatics workflow used to characterize the cervicovaginal bacterial microbiota according to HPV-68 status.

The scripts are organized into sequential analysis stages.

## Directory structure


```text
scripts/
├── config.example.sh
├── README.md
├── 01_quality_control/
├── 02_preprocessing/
├── 03_qiime2/
├── 04_statistical_analysis/
├── 05_export/
└── templates/
    ├── manifest_paired_end_template.tsv
    └── metadata_template.tsv
```


## Workflow stages

| Directory | Description |
|---|---|
| `01_quality_control/` | Quality assessment of raw and processed sequencing reads using FastQC and MultiQC. |
| `02_preprocessing/` | Primer removal and read filtering using Cutadapt and Trimmomatic. |
| `03_qiime2/` | Sequence import, ASV inference, taxonomic classification, phylogenetic analysis, and diversity analyses using QIIME 2. |
| `04_statistical_analysis/` | Statistical analysis and visualization in R, including diversity, taxonomic composition, and CST analyses. |
| `05_export/` | Export of QIIME 2 artifacts and results for downstream analysis. |
| `templates/` | Example templates for paired-end sequence manifests and sample metadata.|

## Requirements

The workflow uses the following software:

- FastQC
- MultiQC
- Cutadapt
- Trimmomatic
- QIIME 2
- R
- R packages: `tidyverse`, `vegan`, `phyloseq`, and `flextable`
- BIOM command-line interface

Some scripts require additional R packages. These dependencies are indicated in the corresponding scripts or documentation.

## Configuration

Before running the scripts:

1. Install the required software.
2. Prepare the input sequencing files and metadata.
3. Review `config.example.sh`.
4. Adapt the project directory and file paths to your computer.
5. Check the input and output paths specified in each script.

The example configuration file is a template. It must be adapted to the local environment before use.


## Templates

The `templates/` directory contains example files that can be adapted to individual studies:

- `manifest_paired_end_template.tsv`: Example QIIME 2 paired-end sequence manifest containing sample identifiers and absolute FASTQ file paths.
- `metadata_template.tsv`: Example sample metadata table for downstream microbiome and statistical analyses.

Replace all example values with the corresponding information from your own study before running the workflow.

Ensure that sample identifiers are consistent between the manifest, metadata file, and sequencing data.


## Execution order

The general workflow follows this order:

1. Quality control of raw reads.
2. Primer removal and read preprocessing.
3. Import and processing of sequences in QIIME 2.
4. Statistical analysis and visualization in R.
5. Export of selected results and artifacts.

Refer to each directory's README for additional instructions.

## Input data and privacy

Raw sequencing reads, sample identifiers, clinical metadata, and other potentially identifying information are not included in this repository.

Users must provide their own input data and ensure that they have the appropriate permissions to use and share them.

## Reproducibility

The scripts are provided as an organized and adaptable reference for the workflow. File paths, metadata column names, software versions, and input formats may need to be adjusted according to the user's environment and dataset.

Not every script is necessarily a standalone reproduction of the original analysis. Check the corresponding documentation and input requirements before execution.

