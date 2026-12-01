#!/bin/bash
# 18. Crear un script que verifique cada 10 segundos si un usuario se ha logueado en
# el sistema (el nombre del usuario será pasado por parámetro). Cuando el usuario
# finalmente se loguee, el programa deberá mostrar el mensaje ”Usuario XXX
# logueado en el sistema” y salir.

if [ $# -eq 0 ]; then
	exit 1
fi

usuario=$1
seLogueo=0


while [ $seLogueo -eq 0 ]; do
	seLogueo=$(who | cut -d " " -f 1 | grep -l "$usuario" | wc -l)
	echo "${seLogueo}"
	if [ $seLogueo -eq 0 ]; then
		echo "no se logueo"
		sleep 1
	fi
done
echo "se logueo"i
