# Alineamiento de secuencias y construcción del árbol filogenético.

PROJECT_DIR="$HOME/YOUR_STUDY"

mkdir -p "$PROJECT_DIR/data/dada/phylogeny"

qiime phylogeny align-to-tree-mafft-fasttree \
    --i-sequences "$PROJECT_DIR/data/dada/rep-seqs.qza" \
    --output-dir "$PROJECT_DIR/data/dada/phylogeny"
