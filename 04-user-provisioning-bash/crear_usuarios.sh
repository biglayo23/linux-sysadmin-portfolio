#!/bin/bash
#Creacion de usuarios automatico.

ARCHIVO="nuevos_empleados.txt"
GRUPO="soporte_ti"

if [ "$EUID" -ne 0 ]; then
	echo "Error: No se encuentra $ARCHIVO"
	exit 1
fi

if [ ! -f "$ARCHIVO" ]; then
	echo "Error: No se encuentra $ARCHIVO"
	exit 1
fi

for USUARIO in $(cat "$ARCHIVO"); do
	if id "$USUARIO" >/dev/null 2>&1; then
		echo "[OMITIDO] El usuario $USUARIO ya existe."
	else
		useradd -m -g "$GRUPO" -s /bin/bash "$USUARIO"
		echo "[CREADO] Usuario $USUARIO asignado al grupo $GRUPO."
	fi
done

