# Importación de las lecturas pareadas procesadas con Cutadapt a QIIME 2.

PROJECT_DIR="$HOME/YOUR_STUDY"

mkdir -p "$PROJECT_DIR/data/qiime"

qiime tools import \
    --type 'SampleData[PairedEndSequencesWithQuality]' \
    --input-path "$PROJECT_DIR/data/qiime/manifest_trimmed.tsv" \
    --output-path "$PROJECT_DIR/data/qiime/demux-trimmed.qza" \
    --input-format PairedEndFastqManifestPhred33V2

qiime demux summarize \
    --i-data "$PROJECT_DIR/data/qiime/demux-trimmed.qza" \
    --o-visualization "$PROJECT_DIR/data/qiime/demux-trimmed.qzv"
