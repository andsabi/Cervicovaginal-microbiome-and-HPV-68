# Filtrado de calidad de las lecturas pareadas mediante Trimmomatic.
# Los archivos de entrada corresponden a las salidas de Cutadapt.

PROJECT_DIR="$HOME/YOUR_STUDY"

mkdir -p "$PROJECT_DIR/data/trimmomatic"

cd "$PROJECT_DIR/data/cutadapt"

for r1 in *_R1_trimmed.fastq.gz; do
    sample="${r1%_R1_trimmed.fastq.gz}"

    trimmomatic PE -threads 8 \
        "${sample}_R1_trimmed.fastq.gz" \
        "${sample}_R2_trimmed.fastq.gz" \
        "$PROJECT_DIR/data/trimmomatic/${sample}_R1_paired.fastq.gz" \
        "$PROJECT_DIR/data/trimmomatic/${sample}_R1_unpaired.fastq.gz" \
        "$PROJECT_DIR/data/trimmomatic/${sample}_R2_paired.fastq.gz" \
        "$PROJECT_DIR/data/trimmomatic/${sample}_R2_unpaired.fastq.gz" \
        SLIDINGWINDOW:4:20 MINLEN:200
done
