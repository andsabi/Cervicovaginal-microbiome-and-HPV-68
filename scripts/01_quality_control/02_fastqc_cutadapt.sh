# Control de calidad de las lecturas FASTQ después de Cutadapt.
# Los archivos evaluados corresponden al procesamiento de cada estudio.

PROJECT_DIR="$HOME/YOUR_STUDY"

mkdir -p "$PROJECT_DIR/data/fastqc_2"

fastqc "$PROJECT_DIR"/data/cutadapt/*.fastq.gz -o "$PROJECT_DIR/data/fastqc_2"
