
# 02_export_taxonomy.sh
# Export taxonomy assignments from QIIME 2

PROJECT_DIR="$HOME/YOUR_STUDY"

INPUT_FILE="$PROJECT_DIR/data/taxonomy/taxonomy.qza"
OUTPUT_DIR="$PROJECT_DIR/data/export/taxonomy"

mkdir -p "$OUTPUT_DIR"

qiime tools export \
  --input-path "$INPUT_FILE" \
  --output-path "$OUTPUT_DIR"

echo "Taxonomy exported successfully."
