# Asignación taxonómica de las secuencias representativas mediante classify-sklearn.

PROJECT_DIR="$HOME/YOUR_STUDY"

CLASSIFIER="$HOME/path/to/your_classifier.qza"

mkdir -p "$PROJECT_DIR/data/taxonomy"

qiime feature-classifier classify-sklearn \
    --i-classifier "$CLASSIFIER" \
    --i-reads "$PROJECT_DIR/data/dada/rep-seqs.qza" \
    --o-classification "$PROJECT_DIR/data/taxonomy/taxonomy.qza"

qiime metadata tabulate \
    --m-input-file "$PROJECT_DIR/data/taxonomy/taxonomy.qza" \
    --o-visualization "$PROJECT_DIR/data/taxonomy/taxonomy.qzv"

qiime taxa barplot \
    --i-table "$PROJECT_DIR/data/dada/table.qza" \
    --i-taxonomy "$PROJECT_DIR/data/taxonomy/taxonomy.qza" \
    --m-metadata-file "$PROJECT_DIR/data/taxonomy/metadata.tsv" \
    --o-visualization "$PROJECT_DIR/data/taxonomy/taxa-barplot.qzv"
