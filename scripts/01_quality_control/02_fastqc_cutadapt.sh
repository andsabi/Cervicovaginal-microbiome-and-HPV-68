#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/../config.sh"

mkdir -p "${FASTQC_CUTADAPT_DIR}"
shopt -s nullglob
reads=("${CUTADAPT_DIR}"/*.fastq.gz)
if ((${#reads[@]} == 0)); then
  echo "No Cutadapt FASTQ outputs found in ${CUTADAPT_DIR}" >&2
  exit 1
fi
fastqc "${reads[@]}" --threads "${THREADS}" --outdir "${FASTQC_CUTADAPT_DIR}"
