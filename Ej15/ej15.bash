# 15. El comando cut nos permite procesar las líneas de la entrada que reciba (archivo,
# entrada estándar, resultado de otro comando, etc) y cortar columnas o campos,
# siendo posible indicar cuál es el delimitador de las mismas. Investigue los
# parámetros que puede recibir este comando y cite ejemplos de uso

# Opciones principales
# 
# • -c RANGO: Extrae caracteres por posición.
# • -b RANGO: Extrae bytes por posición.
# • -f RANGO: Extrae campos (columnas).
# • -d DELIM: Define el carácter separador de campos (por defecto es el tabulador).
# • --output-delimiter DELIM: Define un separador distinto para la salida.
# 
# Formatos de rango
# 
# • N: Solo la posición o campo N.
# • N,M: Posiciones o campos N y M.
# • N-M: Desde N hasta M (inclusive).
# • N-: Desde N hasta el final de la línea.
# • -M: Desde el inicio hasta M.

echo "usuario@ejemplo.com" | cut -d'@' -f2
# cut -d',' -f2 empleados.csv
# cut -d',' -f1-3 empleados.csv