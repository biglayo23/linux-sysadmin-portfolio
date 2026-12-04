#!/usr/bin/env bash
# ==============================================================================
# Script: crear_usuarios.sh
# Descripcion: Aprovisiona cuentas de usuario de forma masiva e idempotente a
#              partir de un archivo de texto, asegurando la creacion previa del
#              grupo departamental y validando privilegios de superusuario.
# Uso: sudo ./crear_usuarios.sh [archivo_usuarios]
# ==============================================================================

set -euo pipefail

ARCHIVO="${1:-nuevos_empleados.txt}"
GRUPO="soporte_ti"

# 1. Validar ejecucion con privilegios de root
if [[ "$EUID" -ne 0 ]]; then
    echo "Error: Este script debe ejecutarse como root (usa: sudo $0)." >&2
    exit 1
fi

# 2. Validar existencia y lectura del archivo de entrada
if [[ ! -f "$ARCHIVO" || ! -r "$ARCHIVO" ]]; then
    echo "Error: No se encuentra o no se puede leer el archivo '$ARCHIVO'." >&2
    exit 1
fi

# 3. Asegurar que el grupo principal exista (idempotencia)
if ! getent group "$GRUPO" >/dev/null 2>&1; then
    groupadd "$GRUPO"
    echo "[GRUPO CREADO] Se creo el grupo '$GRUPO'."
fi

# 4. Procesar usuarios linea por linea ignorando espacios y comentarios
while IFS= read -r USUARIO || [[ -n "$USUARIO" ]]; do
    # Limpiar espacios en blanco y saltar lineas vacias o comentadas
    USUARIO=$(echo "$USUARIO" | xargs)
    [[ -z "$USUARIO" || "$USUARIO" == \#* ]] && continue

    if id "$USUARIO" >/dev/null 2>&1; then
        echo "[OMITIDO] El usuario '$USUARIO' ya existe en el sistema."
    else
        useradd -m -g "$GRUPO" -s /bin/bash "$USUARIO"
        echo "[CREADO] Usuario '$USUARIO' creado y asignado al grupo '$GRUPO'."
    fi
done < "$ARCHIVO"
