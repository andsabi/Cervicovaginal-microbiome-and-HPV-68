# Agrupación de características a nivel de género y análisis diferencial mediante ANCOM.

PROJECT_DIR="$HOME/YOUR_STUDY"

mkdir -p "$PROJECT_DIR/data/taxonomy/ancom"

qiime taxa collapse \
    --i-table "$PROJECT_DIR/data/core/core-metrics/rarefied_table.qza" \
    --i-taxonomy "$PROJECT_DIR/data/taxonomy/taxonomy.qza" \
    --p-level 6 \
    --o-collapsed-table "$PROJECT_DIR/data/taxonomy/ancom/taxa_16.qza"

qiime composition add-pseudocount \
    --i-table "$PROJECT_DIR/data/taxonomy/ancom/taxa_16.qza" \
    --o-composition-table "$PROJECT_DIR/data/taxonomy/ancom/comp-taxa-16.qza"

qiime composition ancom \
    --i-table "$PROJECT_DIR/data/taxonomy/ancom/comp-taxa-16.qza" \
    --m-metadata-file "$PROJECT_DIR/data/taxonomy/metadata.tsv" \
    --m-metadata-column VPH_68 \
    --o-visualization "$PROJECT_DIR/data/taxonomy/ancom/ancom_VPH68.qzv"

qiime composition ancom \
    --i-table "$PROJECT_DIR/data/taxonomy/ancom/comp-taxa-16.qza" \
    --m-metadata-file "$PROJECT_DIR/data/taxonomy/metadata.tsv" \
    --m-metadata-column Coinfection \
    --o-visualization "$PROJECT_DIR/data/taxonomy/ancom/ancom_coinfection.qzv"
