    (5pts) Escriba un script de Bash que retorne en pantalla la cantidad de archivos (solo archivos) del directorio
/var/log/$SERVICE que contienen un patrón de texto que el usuario pasa como parámetro (si no se recibe el parametro,
finalizar inmediatamente el script con código de error 58), $SERVICE es una variable de entorno, si la misma no posee ningún
valor debe tomar el valor por defecto "local_service". El script debe finalizar retornando el valor que indica que el proceso se
ejecutó correctamente.

(5pts) Con el objetivo de analizar el consumo de recursos del sistema por parte de los usuarios, codificar un script que
implemente las siguientes funciones
esta_logueado():devuelve true si el usuario pasado como argumento está logueado.
cant_archivos(): Recibe un nombre de usuario como parámetro, debe validar que éste NO esté logueado, en cuyo caso debe
devolver la cantidad de archivos que dicho usuario posee en su directorio personal (pista: recuerde el archivo que contiene
toda la información de los usuarios del sistema). Si está logueado, simplemente retorna código de error 58.
cant_procesos(): Recibe un usuario como parámetro, debe validar que el mismo esté logueado, en caso afirmativo debe
devolver la cantidad de procesos que el usuario está ejecutando y cuyo nombre coincide con un patrón que la función también
recibe como parámetro
