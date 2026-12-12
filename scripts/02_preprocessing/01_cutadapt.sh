# Eliminación de los cebadores de las lecturas FASTQ mediante Cutadapt.
# Utilice el manifest.tsv de su propio estudio.

PROJECT_DIR="$HOME/YOUR_STUDY"

mkdir -p "$PROJECT_DIR/data/cutadapt"

tail -n +2 "$PROJECT_DIR/data/qiime/manifest.tsv" | while IFS=$'\t' read -r sample r1 r2; do
    cutadapt \
        -g CCTACGGGNGGCWGCAG \
        -G GACTACHVGGGTATCTAATCC \
        -o "$PROJECT_DIR/data/cutadapt/${sample}_R1_trimmed.fastq.gz" \
        -p "$PROJECT_DIR/data/cutadapt/${sample}_R2_trimmed.fastq.gz" \
        "$r1" "$r2"
done
