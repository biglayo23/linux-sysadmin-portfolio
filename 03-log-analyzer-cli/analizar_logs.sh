#!/bin/bash
#Analisis de logs

ARCHIVO=$1

if [ -z "$ARCHIVO" ]; then
	echo "Uso correcto: ./analizar_logs.sh <archivo_de_log>"
	exit 1
fi

if [ ! -f "$ARCHIVO" ]; then
	echo "Error: El archivo '$ARCHIVO' no existe."
	exit 1
fi

echo "===== Reporte de seguridad para: $ARCHIVO ====="
echo "Total de intentos fallidos (401): $(grep "401" "$ARCHIVO" | wc -l)"
echo "IPs sospechosas detectadas:"
grep "401" "$ARCHIVO" | cut -d " " -f 1 | sort | uniq -c

