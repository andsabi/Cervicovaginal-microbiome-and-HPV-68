# Eliminación de ruido y generación de ASV mediante DADA2.

PROJECT_DIR="$HOME/YOUR_STUDY"

mkdir -p "$PROJECT_DIR/data/dada"

qiime dada2 denoise-paired \
    --i-demultiplexed-seqs "$PROJECT_DIR/data/qiime/demux-trimmed.qza" \
    --p-trim-left-f 0 \
    --p-trim-left-r 0 \
    --p-trunc-len-f 280 \
    --p-trunc-len-r 270 \
    --o-representative-sequences "$PROJECT_DIR/data/dada/rep-seqs.qza" \
    --o-table "$PROJECT_DIR/data/dada/table.qza" \
    --o-denoising-stats "$PROJECT_DIR/data/dada/dada2-stats.qza"

qiime metadata tabulate \
    --m-input-file "$PROJECT_DIR/data/dada/dada2-stats.qza" \
    --o-visualization "$PROJECT_DIR/data/dada/dada2-stats.qzv"

qiime feature-table summarize \
    --i-table "$PROJECT_DIR/data/dada/table.qza" \
    --o-visualization "$PROJECT_DIR/data/dada/table.qzv"
