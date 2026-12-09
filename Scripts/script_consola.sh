#!/usr/bin/env bash
set -u

ORIGEN="/srv/proyecto"

if [ "$#" -ne 1 ]; then
    echo "Error: debes indicar exactamente un argumento (directorio de destino)." >&2
    echo "Uso: $0 <directorio_destino>" >&2
    exit 1
fi

DESTINO="$1"

if [ ! -d "$ORIGEN" ]; then
    echo "Error: el directorio de origen '$ORIGEN' no existe." >&2
    exit 2
fi

if [ ! -r "$ORIGEN" ]; then
    echo "Error: no tienes permisos de lectura sobre '$ORIGEN'." >&2
    exit 3
fi

mkdir -p "$DESTINO" 2>/dev/null
if [ ! -d "$DESTINO" ] || [ ! -w "$DESTINO" ]; then
    echo "Error: no se puede escribir en el directorio de destino '$DESTINO'." >&2
    exit 4
fi

FECHA=$(date +"%Y%m%d_%H%M%S")
ARCHIVO="$DESTINO/respaldo_proyecto_$FECHA.tar.gz"

echo "Iniciando copia de seguridad de '$ORIGEN' hacia '$ARCHIVO'..."
if tar -czf "$ARCHIVO" -C "$(dirname "$ORIGEN")" "$(basename "$ORIGEN")" 2>/dev/null; then
    echo "OK: copia de seguridad creada correctamente en '$ARCHIVO'."
    exit 0
else
    echo "Error: falló la creación del archivo comprimido '$ARCHIVO'." >&2
    exit 5
fi
