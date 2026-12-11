# Bioinformatics Workflow

## Overview

The bioinformatics workflow was designed to characterize the cervicovaginal bacterial microbiota using 16S rRNA gene sequencing data from paired-end reads.

## 1. Sequencing quality assessment

Raw sequencing reads were evaluated using:

- **FastQC:** assessment of sequencing quality metrics.
- **MultiQC:** aggregation and visualization of quality control reports.

## 2. Sequence preprocessing

Sequence preprocessing involved:

- **Cutadapt:** removal of primers and adapters.
- **Trimmomatic:** quality trimming using the parameters `SLIDINGWINDOW:4:20` and `MINLEN:200`.
- FastQC and MultiQC were used to assess the processed reads.

## 3. Amplicon sequence processing

Sequence processing was performed using **QIIME 2 (version 2024.10)** and its DADA2 implementation.

The paired-end denoising procedure included:

- Quality filtering and read denoising.
- Chimera removal.
- Amplicon sequence variant (ASV) inference.
- Generation of representative sequences and an ASV feature table.

DADA2 parameters included `trim-left 0`, `trunc-len-f 280`, and `trunc-len-r 270`.

## 4. Taxonomic classification

Taxonomic assignment was performed in QIIME 2 using the SILVA 138.1 reference database and the `classify-sklearn` method.

## 5. Microbial diversity analysis

Microbial diversity was evaluated using alpha and beta diversity metrics.

- **Alpha diversity:** Observed ASVs, Shannon index, Pielou's evenness, and Faith's phylogenetic diversity.
- **Beta diversity:** Bray–Curtis, Jaccard, weighted UniFrac, and unweighted UniFrac distances.
- **Ordination:** Principal coordinates analysis (PCoA).

Rarefaction was performed at a sampling depth of 30,000 reads per sample.

## 6. Community state types

Cervicovaginal community state types (CSTs) were characterized to describe the distribution of bacterial community profiles.

## 7. Statistical analysis and visualization

Statistical analyses and data visualization were conducted in R using packages for microbial community analysis, statistical testing, and graphical representation.
