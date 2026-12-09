# Script gráfico para crear una copia comprimida de una carpeta.

# Muestra un mensaje de error en una ventana.
mostrar_error() {
    zenity --error --title="Error en el respaldo" --text="$1"
}

# Comprueba que las herramientas necesarias estén instaladas.
if ! command -v zenity >/dev/null 2>&1 || ! command -v tar >/dev/null 2>&1; then
    echo "Error: se necesita instalar zenity y tar."
    exit 1
fi

# Permite seleccionar la carpeta que se desea respaldar.
carpeta=$(zenity --file-selection --directory \
    --title="Selecciona la carpeta que deseas respaldar")

# Si el usuario cancela la selección, termina el programa.
if [ $? -ne 0 ] || [ -z "$carpeta" ]; then
    exit 0
fi

# Comprueba que la carpeta seleccionada exista.
if [ ! -d "$carpeta" ]; then
    mostrar_error "La carpeta seleccionada no existe."
    exit 1
fi

# Obtiene la ubicación y el nombre de la carpeta.
nombre=$(basename "$carpeta")
ubicacion=$(dirname "$carpeta")

# Genera un nombre único para el archivo de respaldo.
fecha=$(date +"%Y%m%d_%H%M%S")
respaldo="$ubicacion/${nombre}_respaldo_${fecha}.tar.gz"

# Cuenta los archivos de la carpeta seleccionada.
cantidad=0
while IFS= read -r -d '' archivo; do
    ((cantidad++))
done < <(find "$carpeta" -type f -print0)

# Comprime la carpeta y guarda el respaldo en su ubicación superior.
if tar -czf "$respaldo" -C "$ubicacion" "$nombre"; then
    zenity --info \
        --title="Respaldo completado" \
        --text="Se creó el respaldo correctamente.\n\nArchivo: $respaldo\nArchivos encontrados: $cantidad"
else
    mostrar_error "No fue posible crear el respaldo."
    exit 1
fi
