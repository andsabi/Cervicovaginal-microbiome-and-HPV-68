#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/../config.sh"

mkdir -p "${FASTQC_RAW_DIR}"
shopt -s nullglob
reads=("${RAW_DIR}"/*/*.fastq.gz)
if ((${#reads[@]} == 0)); then
  echo "No .fastq.gz files found under ${RAW_DIR}" >&2
  exit 1
fi
fastqc "${reads[@]}" --threads "${THREADS}" --outdir "${FASTQC_RAW_DIR}"
