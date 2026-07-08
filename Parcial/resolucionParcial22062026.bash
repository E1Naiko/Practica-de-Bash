#    (5pts) Escriba un script de Bash que retorne en pantalla la cantidad de archivos (solo archivos) del directorio
#    /var/log/$SERVICE que contienen un patrón de texto que el usuario pasa como parámetro (si no se recibe el parametro,
#    finalizar inmediatamente el script con código de error 58), $SERVICE es una variable de entorno, si la misma no posee ningún
#    valor debe tomar el valor por defecto "local_service". El script debe finalizar retornando el valor que indica que el proceso se
#    ejecutó correctamente.

#        (5pts) Con el objetivo de analizar el consumo de recursos del sistema por parte de los usuarios, codificar un script que
#    implemente las siguientes funciones


#    esta_logueado():devuelve true si el usuario pasado como argumento está logueado.

#    cant_archivos(): Recibe un nombre de usuario como parámetro, debe validar que éste NO esté logueado, en cuyo caso debe
#    devolver la cantidad de archivos que dicho usuario posee en su directorio personal (pista: recuerde el archivo que contiene
#    toda la información de los usuarios del sistema). Si está logueado, simplemente retorna código de error 58.


#    cant_procesos(): Recibe un usuario como parámetro, debe validar que el mismo esté logueado, en caso afirmativo debe
#    devolver la cantidad de procesos que el usuario está ejecutando y cuyo nombre coincide con un patrón que la función también
#    recibe como parámetro

# --------------------------- PROGRAMA INCISO 1 ---------------------------

if [[ !$# -eq 0 ]]; then
    exit 58
fi

#    Operador ternario en bash

service = ${SERVICE:-local_service}

directorio = "/var/log/$SERVICE"
patron = "$1"
cnt = 0

for archivo in "$directorio"/*; do
    #    Si el elemento actual es un archivo
    if [ -f "$archivo" ]; then

        #    GREP: Global Regular Expresion Print
        #    entonces busco el patron en el archivo con el grep, -q sirve para que no se postee en pantalla
        if grep -q "$patron" "$archivo"; then
            ((cnt++))
        fi
    fi
done

echo "$contador"
exit 0

# --------------------------- PROGRAMA INCISO 2 ---------------------------

esta_logueado() {
    if [ $# -eq 0 ]; then
        return 1
    fi

    # La salida del comando who, la voy a enviar utilizando | (pipe) al grep.
    # el comando who muestra todos los usuarios logueados
    # el comando grep en este caso busca si se cumple la variable pasada EXACTAMENTE con esa palabrea y no listar nada en pantalla: -WordQuiet
    if who | grep -wq "$*"; then
        echo 1
        return 0
    fi

    echo 0
}

cant_archivos(){
    # chequeo cantidad de parametros
    if [ $# -eq 0 ]; then
        return 1
    fi

    # chequeo si esta logueado o no, bash esta programado en c asi que 0 es false y cualquier otra cosa es true
    if [[ $(esta_logueado $*) ]]; then
        return 58
    fi

    cArchivos = 0

    # Extraemos el home directamente de /etc/passwd para el usuario recibido ($*)
    home_dir=$(grep "^$*:" /etc/passwd | cut -d: -f6)

    #
    if [ -d "$home_dir" ]]; then
        cArchivo = $(find "$home_dir" -type f | wc -l)
    fi
    return 0
}
