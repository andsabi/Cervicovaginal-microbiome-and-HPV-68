# Evaluación de diferencias en diversidad beta mediante PERMANOVA.

PROJECT_DIR="$HOME/YOUR_STUDY"

mkdir -p "$PROJECT_DIR/data/core/beta"

qiime diversity beta-group-significance \
    --i-distance-matrix "$PROJECT_DIR/data/core/core-metrics/weighted_unifrac_distance_matrix.qza" \
    --m-metadata-file "$PROJECT_DIR/data/taxonomy/metadata.tsv" \
    --m-metadata-column VPH_68 \
    --p-method permanova \
    --p-pairwise \
    --o-visualization "$PROJECT_DIR/data/core/beta/weighted_unifrac_permanova.qzv"

qiime diversity beta-group-significance \
    --i-distance-matrix "$PROJECT_DIR/data/core/core-metrics/bray_curtis_distance_matrix.qza" \
    --m-metadata-file "$PROJECT_DIR/data/taxonomy/metadata.tsv" \
    --m-metadata-column VPH_68 \
    --p-method permanova \
    --p-pairwise \
    --o-visualization "$PROJECT_DIR/data/core/beta/bray_curtis_permanova.qzv"

qiime diversity beta-group-significance \
    --i-distance-matrix "$PROJECT_DIR/data/core/core-metrics/bray_curtis_distance_matrix.qza" \
    --m-metadata-file "$PROJECT_DIR/data/taxonomy/metadata.tsv" \
    --m-metadata-column CST \
    --p-method permanova \
    --p-pairwise \
    --o-visualization "$PROJECT_DIR/data/core/beta/CST_permanova.qzv"

qiime diversity beta-group-significance \
    --i-distance-matrix "$PROJECT_DIR/data/core/core-metrics/unweighted_unifrac_distance_matrix.qza" \
    --m-metadata-file "$PROJECT_DIR/data/taxonomy/metadata.tsv" \
    --m-metadata-column VPH_68 \
    --p-method permanova \
    --p-pairwise \
    --o-visualization "$PROJECT_DIR/data/core/beta/unweighted_unifrac_permanova.qzv"
