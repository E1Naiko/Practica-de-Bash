#!/bin/bash

# 1. Validar que se haya recibido la extensión como parámetro
if [[ $# -eq 0 ]]; then
    echo "Error: No se encontraron parámetros."
    echo "Uso: $0 <extensión> (Ejemplo: $0 txt o $0 .txt)"
    exit 1
fi

# Tomamos la extensión del primer parámetro
# ${1#.} elimina el punto inicial si el usuario escribió ".txt" en lugar de "txt"
ext="${1#.}"
archivo_salida="reporte.txt"

# Limpiamos o creamos el archivo de reporte con los encabezados
echo -e "USUARIO\tCANTIDAD" > "$archivo_salida"

# 2. Obtenemos la lista de usuarios del sistema desde /etc/passwd
# (cut -d: -f1 obtiene solo la primera columna con los nombres de usuario)
cut -d: -f1 /etc/passwd | while read -r usuario; do

    # 3. Contamos los archivos del usuario con esa extensión en /home
    # (Si la búsqueda debe ser en todo el disco, se cambia /home por /)
    cantidad=$(find /home -user "$usuario" -name "*.${ext}" 2>/dev/null | wc -l)

    # 4. Si el usuario posee al menos 1 archivo con esa extensión, lo agregamos al reporte
    if [[ $cantidad -gt 0 ]]; then
        echo -e "${usuario}\t${cantidad}" >> "$archivo_salida"
    fi
done

echo "Reporte generado con éxito en el archivo '$archivo_salida'."
