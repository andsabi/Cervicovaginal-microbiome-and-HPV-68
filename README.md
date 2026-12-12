# Cervicovaginal microbiome and HPV-68

**Bioinformatics characterization of the cervicovaginal bacterial microbiota according to HPV-68 status in Peruvian women of reproductive age.**

## Project overview

This project focuses on the bioinformatics characterization of the cervicovaginal bacterial microbiota using 16S rRNA gene sequencing data. It explores bacterial community composition, microbial diversity and community state types (CSTs) according to HPV-68 status.

## Research objectives

- Characterize bacterial community composition and diversity according to HPV-68 status.
- Describe the distribution of cervicovaginal community state types (CSTs).
- Evaluate differences in bacterial community structure across CSTs.

## Bioinformatics workflow

The analytical workflow included:

1. Sequencing quality assessment using FastQC and MultiQC.
2. Sequence preprocessing using Cutadapt and Trimmomatic.
3. Amplicon sequence variant (ASV) inference using DADA2 within QIIME 2.
4. Taxonomic classification using the SILVA reference database.
5. Alpha and beta diversity analysis.
6. Community state type characterization.
7. Statistical analysis and data visualization in R.

## Tools and technologies

- **QIIME 2:** Microbiome bioinformatics analysis.
- **DADA2:** ASV inference and sequence denoising.
- **Cutadapt:** Primer and adapter trimming.
- **Trimmomatic:** Quality trimming.
- **FastQC / MultiQC:** Sequencing quality control.
- **R:** Statistical analysis and visualization.
- **SILVA:** Taxonomic reference database.


## Repository structure

```text
.
├── docs/
│   ├── project_overview.md
│   └── bioinformatics_workflow.md
├── references/
│   └── software_and_resources.md
├── scripts/
│   ├── README.md
│   ├── config.example.sh
│   ├── 01_quality_control/
│   ├── 02_preprocessing/
│   ├── 03_qiime2/
│   ├── 04_statistical_analysis/
│   ├── 05_export/
│   └── templates/
└── README.md
```

The `scripts/` directory contains organized Bash and R scripts
for the main stages of the bioinformatics workflow.

The scripts are provided as reusable templates. Input paths,
metadata files and output directories must be adapted to each
user's study environment.

## Data availability and responsible research

Due to the use of human biological samples, raw sequencing data, sample-level metadata, and potentially sensitive intermediate files are not included in this public repository.

The repository provides an overview of the bioinformatics workflow, analytical approaches, software resources used in the project. Publication of additional research outputs will depend on the corresponding institutional authorization.

## Research area

Bioinformatics | Microbial Ecology | 16S rRNA Gene Sequencing | Cervicovaginal Microbiome | HPV-68
