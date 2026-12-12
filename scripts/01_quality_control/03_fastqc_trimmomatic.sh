#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/../config.sh"

mkdir -p "${FASTQC_TRIMMOMATIC_DIR}" "${MULTIQC_TRIMMOMATIC_DIR}"
shopt -s nullglob
reads=("${TRIMMOMATIC_DIR}"/*_paired.fastq.gz)
if ((${#reads[@]} == 0)); then
  echo "No paired Trimmomatic outputs found in ${TRIMMOMATIC_DIR}" >&2
  exit 1
fi
fastqc "${reads[@]}" --threads "${THREADS}" --outdir "${FASTQC_TRIMMOMATIC_DIR}"
multiqc "${FASTQC_TRIMMOMATIC_DIR}" --outdir "${MULTIQC_TRIMMOMATIC_DIR}"
