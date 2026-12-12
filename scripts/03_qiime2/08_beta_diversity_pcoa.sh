# Análisis de coordenadas principales (PCoA) de las matrices de distancia.

PROJECT_DIR="$HOME/YOUR_STUDY"

mkdir -p "$PROJECT_DIR/data/core/pcoa"

qiime diversity pcoa \
    --i-distance-matrix "$PROJECT_DIR/data/core/core-metrics/weighted_unifrac_distance_matrix.qza" \
    --o-pcoa "$PROJECT_DIR/data/core/pcoa/weighted_unifrac_pcoa_results.qza"

qiime diversity pcoa \
    --i-distance-matrix "$PROJECT_DIR/data/core/core-metrics/unweighted_unifrac_distance_matrix.qza" \
    --o-pcoa "$PROJECT_DIR/data/core/pcoa/unweighted_unifrac_pcoa_results.qza"

qiime emperor plot \
    --i-pcoa "$PROJECT_DIR/data/core/pcoa/weighted_unifrac_pcoa_results.qza" \
    --m-metadata-file "$PROJECT_DIR/data/taxonomy/metadata.tsv" \
    --o-visualization "$PROJECT_DIR/data/core/pcoa/weighted_unifrac_emperor.qzv"

qiime emperor plot \
    --i-pcoa "$PROJECT_DIR/data/core/pcoa/unweighted_unifrac_pcoa_results.qza" \
    --m-metadata-file "$PROJECT_DIR/data/taxonomy/metadata.tsv" \
    --o-visualization "$PROJECT_DIR/data/core/pcoa/unweighted_unifrac_emperor.qzv"
