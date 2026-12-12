# Cervicovaginal microbiome and HPV-68

**Bioinformatics characterization of the cervicovaginal bacterial microbiota according to HPV-68 status in Peruvian women of reproductive age.**

## Project overview

This project focuses on the bioinformatics characterization of the cervicovaginal bacterial microbiota using 16S rRNA gene sequencing data. It explores bacterial community composition, microbial diversity and community state types (CSTs) according to HPV-68 status.

## Research objectives

- Characterize bacterial community composition and diversity according to HPV-68 status.
- Describe the distribution of cervicovaginal community state types (CSTs).
- Evaluate differences in bacterial community structure across CSTs.


## Bioinformatics workflow

The bioinformatics workflow included the following stages:

1. Raw sequencing quality assessment using FastQC.
2. Primer removal using Cutadapt.
3. Quality trimming using Trimmomatic as an additional preprocessing step.
4. Paired-end sequence import into QIIME 2 using the Cutadapt-processed reads.
5. ASV inference and chimera removal using DADA2.
6. Taxonomic classification using the SILVA reference database.
7. Phylogenetic tree construction and alpha and beta diversity analyses.
8. Cervicovaginal community state type (CST) characterization.
9. Statistical analysis and data visualization using R.


## Tools and technologies

The project used the following bioinformatics tools and resources:

- QIIME 2: Amplicon sequence data processing and microbiome analysis.
- DADA2: Paired-end sequence denoising, chimera removal and ASV inference.
- Cutadapt: Removal of amplification primers.
- Trimmomatic: Additional quality trimming of paired-end reads.
- FastQC: Sequencing quality assessment.
- MultiQC: Aggregation of quality control reports.
- SILVA: Reference database for bacterial taxonomic classification.
- R: Statistical analysis, microbial community assessment and data visualization.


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
