# Evaluación de las diferencias en diversidad alfa entre grupos.

PROJECT_DIR="$HOME/YOUR_STUDY"

mkdir -p "$PROJECT_DIR/data/core/alpha"

qiime diversity alpha-group-significance \
    --i-alpha-diversity "$PROJECT_DIR/data/core/core-metrics/shannon_vector.qza" \
    --m-metadata-file "$PROJECT_DIR/data/taxonomy/metadata.tsv" \
    --o-visualization "$PROJECT_DIR/data/core/alpha/shannon_stats.qzv"

qiime diversity alpha-group-significance \
    --i-alpha-diversity "$PROJECT_DIR/data/core/core-metrics/faith_pd_vector.qza" \
    --m-metadata-file "$PROJECT_DIR/data/taxonomy/metadata.tsv" \
    --o-visualization "$PROJECT_DIR/data/core/alpha/faith_pd_vector.qzv"

qiime diversity alpha-group-significance \
    --i-alpha-diversity "$PROJECT_DIR/data/core/core-metrics/observed_features_vector.qza" \
    --m-metadata-file "$PROJECT_DIR/data/taxonomy/metadata.tsv" \
    --o-visualization "$PROJECT_DIR/data/core/alpha/observed.qzv"

qiime diversity alpha-group-significance \
    --i-alpha-diversity "$PROJECT_DIR/data/core/core-metrics/evenness_vector.qza" \
    --m-metadata-file "$PROJECT_DIR/data/taxonomy/metadata.tsv" \
    --o-visualization "$PROJECT_DIR/data/core/alpha/evenness.qzv"
