# Bioinformatics Workflow

## Overview

The bioinformatics workflow was designed to characterize the cervicovaginal bacterial microbiota using 16S rRNA gene sequencing data.

## 1. Sequencing quality assessment

Raw paired-end sequencing reads were evaluated using:

- FastQC
- MultiQC

These tools were used to assess sequencing quality metrics and summarize quality control reports.

## 2. Sequence preprocessing

Sequence preprocessing involved:

- Primer and adapter trimming using Cutadapt.
- Quality trimming using Trimmomatic.
- Assessment of processed reads using FastQC and MultiQC.

## 3. Amplicon sequence processing

QIIME 2 and DADA2 were used for sequence processing and amplicon sequence variant (ASV) inference.

The workflow included:

- Paired-end read denoising.
- Chimera removal.
- Generation of representative sequences.
- Construction of an ASV feature table.

## 4. Taxonomic classification

Taxonomic assignment was performed using the SILVA reference database within QIIME 2.

## 5. Microbial diversity analysis

Microbial diversity was evaluated through:

- Alpha diversity: Observed ASVs, Shannon index, Pielou's evenness, and Faith's phylogenetic diversity.
- Beta diversity: Bray–Curtis, Jaccard, weighted UniFrac, and unweighted UniFrac distances.
- Principal coordinates analysis (PCoA).

## 6. Community state types

Cervicovaginal community state types (CSTs) were characterized to describe the distribution of bacterial community profiles.

## 7. Statistical analysis and visualization

Statistical analyses and data visualization were conducted in R.

