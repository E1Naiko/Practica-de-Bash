# 16. Realizar un script que reciba como parámetro una extensión y haga un reporte
# con 2 columnas, el nombre de usuario y la cantidad de archivos que posee con
# esa extensión. Se debe guardar el resultado en un archivo llamado reporte.txt

if [ $# -eq 0 ]; then
	echo "Error: no se introdujo parametros"
	exit 1
fi

if [ $# -gt 1 ]; then
	echo "Error: se introdujo demasiados parametros"
	exit 1
fi

touch reporte.txt
echo "$(nombre) $(cantidad)" >> reporte.txt

for dir in /home/*; do
	
done
echo "reporte generado en reporte.txt"
