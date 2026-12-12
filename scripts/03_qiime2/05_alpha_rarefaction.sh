# Evaluación de la profundidad de secuenciación mediante curvas de rarefacción alfa.

PROJECT_DIR="$HOME/YOUR_STUDY"

mkdir -p "$PROJECT_DIR/data/diversity"

qiime diversity alpha-rarefaction \
    --i-table "$PROJECT_DIR/data/dada/table.qza" \
    --i-phylogeny "$PROJECT_DIR/data/dada/phylogeny/rooted_tree.qza" \
    --p-max-depth 50000 \
    --m-metadata-file "$PROJECT_DIR/data/taxonomy/metadata.tsv" \
    --o-visualization "$PROJECT_DIR/data/diversity/alpha-rarefaction.qzv"
