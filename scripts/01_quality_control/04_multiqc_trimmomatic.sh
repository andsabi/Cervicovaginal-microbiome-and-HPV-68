# Integración de los informes FastQC en un único informe MultiQC.
# El informe resume el control de calidad de las lecturas pareadas.

PROJECT_DIR="$HOME/YOUR_STUDY"

mkdir -p "$PROJECT_DIR/data/multiqc_2_2"

multiqc "$PROJECT_DIR/data/fastqc_2_2" -o "$PROJECT_DIR/data/multiqc_2_2"
