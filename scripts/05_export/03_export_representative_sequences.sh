
# 03_export_representative_sequences.sh
# Export representative ASV sequences from QIIME 2

PROJECT_DIR="$HOME/YOUR_STUDY"

INPUT_FILE="$PROJECT_DIR/data/dada/rep-seqs.qza"
OUTPUT_DIR="$PROJECT_DIR/data/export/representative_sequences"

mkdir -p "$OUTPUT_DIR"

qiime tools export \
  --input-path "$INPUT_FILE" \
  --output-path "$OUTPUT_DIR"

echo "Representative sequences exported successfully."
