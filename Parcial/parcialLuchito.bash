# Imprmia todos los usuarios del sistema que contenga una r.

cat "/etc/passwd"| cut -d: -f1 | grep "r"

# cat "/etc/passwd" -> Abre y lee el archivo que contiene la información de todos los usuarios del sistema
# cut -d: -1 -> Este comando procesa la entrada línea por línea, utilizando los dos puntos (:) como delimitador (-d:) y seleccionando únicamente el primer campo (-f1), que corresponde al nombre de usuario
# grep "r" -> Filtra la lista resultante para mostrar solo aquellas líneas (usuarios) que contienen el patrón de texto o letra "r".
