# Control de calidad de las lecturas FASTQ originales del estudio.
# Sustituya YOUR_STUDY por el nombre de la carpeta de su propio proyecto.

PROJECT_DIR="$HOME/YOUR_STUDY"

mkdir -p "$PROJECT_DIR/data/fastqc_1"

fastqc "$PROJECT_DIR"/rawdata/*/*.fastq.gz -o "$PROJECT_DIR/data/fastqc_1"
