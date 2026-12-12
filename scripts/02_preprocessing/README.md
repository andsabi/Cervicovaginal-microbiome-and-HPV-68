
# Sequence preprocessing

This directory contains scripts for primer removal and quality filtering of paired-end FASTQ reads.

## Scripts

| Script | Description |
|---|---|
| `01_cutadapt.sh` | Removes the V3–V4 primer sequences from paired-end reads using Cutadapt. |
| `02_trimmomatic.sh` | Performs quality filtering of paired-end reads using Trimmomatic. |

## Processing parameters

### Cutadapt

The following primer sequences were used:

- Forward: `CCTACGGGNGGCWGCAG`
- Reverse: `GACTACHVGGGTATCTAATCC`

The processed reads are saved in `data/cutadapt/`.

### Trimmomatic

The following parameters were used:

- `SLIDINGWINDOW:4:20`
- `MINLEN:200`
- Paired-end processing with 8 threads.

The output files are saved in `data/trimmomatic/`.

## Important note

Cutadapt and Trimmomatic outputs represent separate processing branches in this project. The reads used as input for QIIME 2 and DADA2 were the Cutadapt-processed reads, not the Trimmomatic outputs.

## Usage

Before running the scripts, configure `PROJECT_DIR` in each file and prepare the paired-end sequence manifest according to the template in `../templates/manifest_paired_end_template.tsv`.
