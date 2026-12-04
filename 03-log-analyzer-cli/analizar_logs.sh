#!/usr/bin/env bash

# ==============================================================================
# Script: analizar_logs.sh
# Descripcion: Audita registros de acceso HTTP (Apache/Nginx) para detectar
#              intentos de autenticacion fallidos (HTTP 401) y listar las IPs
#              ordenadas por frecuencia de ataque.
# Uso: ./analizar_logs.sh <ruta_archivo_log>
# ==============================================================================

set -euo pipefail

ARCHIVO="${1:-}"

if [[ -z "$ARCHIVO" ]]; then
    echo "Uso correcto: $0 <archivo_de_log>" >&2
    exit 1
fi

if [[ ! -f "$ARCHIVO" || ! -r "$ARCHIVO" ]]; then
    echo "Error: El archivo '$ARCHIVO' no existe o no tiene permisos de lectura." >&2
    exit 1
fi

TOTAL_401=$(grep -Ec '" 401 ' "$ARCHIVO" || true)

echo "=================================================="
echo " Reporte de seguridad HTTP para: $ARCHIVO"
echo "=================================================="
echo "Total de intentos fallidos (HTTP 401): $TOTAL_401"
echo ""

if [[ "$TOTAL_401" -eq 0 ]]; then
    echo "No se detectaron intentos de acceso no autorizados (401)."
else
    echo "IPs sospechosas ordenadas por numero de intentos:"
    echo "Intentos | Direccion IP"
    echo "---------+----------------"
    grep -E '" 401 ' "$ARCHIVO" | cut -d " " -f 1 | sort | uniq -c | sort -nr
fi
