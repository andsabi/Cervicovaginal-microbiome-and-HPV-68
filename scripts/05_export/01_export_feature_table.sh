
# 01_export_feature_table.sh
# Export feature table from QIIME 2

PROJECT_DIR="$HOME/YOUR_STUDY"

INPUT_FILE="$PROJECT_DIR/data/dada/table.qza"
OUTPUT_DIR="$PROJECT_DIR/data/export/feature_table"

mkdir -p "$OUTPUT_DIR"

qiime tools export \
  --input-path "$INPUT_FILE" \
  --output-path "$OUTPUT_DIR"

biom convert \
  -i "$OUTPUT_DIR/feature-table.biom" \
  -o "$OUTPUT_DIR/feature-table.tsv" \
  --to-tsv

echo "Feature table exported successfully."
