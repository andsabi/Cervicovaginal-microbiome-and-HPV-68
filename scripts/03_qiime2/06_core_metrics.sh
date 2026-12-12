# Cálculo de métricas de diversidad alfa y beta mediante core-metrics-phylogenetic.

PROJECT_DIR="$HOME/YOUR_STUDY"

mkdir -p "$PROJECT_DIR/data/core"

qiime diversity core-metrics-phylogenetic \
    --i-phylogeny "$PROJECT_DIR/data/dada/phylogeny/rooted_tree.qza" \
    --i-table "$PROJECT_DIR/data/dada/table.qza" \
    --p-sampling-depth 30000 \
    --m-metadata-file "$PROJECT_DIR/data/taxonomy/metadata.tsv" \
    --output-dir "$PROJECT_DIR/data/core/core-metrics"
