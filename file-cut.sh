#!/bin/bash

# file-cut.sh
# Uso: ./file-cut.sh fichero.fastq
# Me quedo con la parte superior 1/NN del fichero (alumnoNN), en lecturas completas de 4 líneas, en mi caso alumno07


FICHERO=$1
NUM=$((10#${USER#alumno}))
[ "$NUM" -eq 1 ] && NUM=10

TOTAL=$(wc -l < "$FICHERO")
LINEAS=$(( TOTAL/NUM/4*4))

head -n "$LINEAS" "$FICHERO" > "$FICHERO.cut"
mv "$FICHERO.cut" "$FICHERO"

echo "$(hostname) | $FICHERO: $TOTAL -> $LINEAS lineas ($((TOTAL/4)) -> $((LINEAS/4)) lecturas, 1/$NUM)"
