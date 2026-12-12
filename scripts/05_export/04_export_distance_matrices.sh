
# 04_export_distance_matrices.sh
# Export beta diversity distance matrices from QIIME 2

PROJECT_DIR="$HOME/YOUR_STUDY"

INPUT_DIR="$PROJECT_DIR/data/core-metrics"
OUTPUT_DIR="$PROJECT_DIR/data/export/distance_matrices"

mkdir -p "$OUTPUT_DIR"

qiime tools export \
  --input-path "$INPUT_DIR/bray_curtis_distance_matrix.qza" \
  --output-path "$OUTPUT_DIR/bray_curtis"

qiime tools export \
  --input-path "$INPUT_DIR/weighted_unifrac_distance_matrix.qza" \
  --output-path "$OUTPUT_DIR/weighted_unifrac"

qiime tools export \
  --input-path "$INPUT_DIR/unweighted_unifrac_distance_matrix.qza" \
  --output-path "$OUTPUT_DIR/unweighted_unifrac"

echo "Distance matrices exported successfully."
