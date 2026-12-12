# Control de calidad de las lecturas pareadas obtenidas con Trimmomatic.
# Se evalúan únicamente los archivos que terminan en _paired.fastq.gz.

PROJECT_DIR="$HOME/YOUR_STUDY"

mkdir -p "$PROJECT_DIR/data/fastqc_2_2"

fastqc "$PROJECT_DIR"/data/trimmomatic/*_paired.fastq.gz -o "$PROJECT_DIR/data/fastqc_2_2"
