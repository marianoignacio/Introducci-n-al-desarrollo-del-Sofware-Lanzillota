#!/bin/bash

if [ $# -lt 1 ]; then
echo "Ingrese el nombre de un archivo en el segundo parámetro"
fi

# el parámetro $1 es el segundo parámetro
arch=$1


if [ $# -eq 1 ]; then
echo -e "ingrese \n1: para leer el archivo $arch \n 2:Editar el archivo \n 3:Ver los permisos del archivo (escriba una opción del 1 al 3 * para salir)"
read op

case $op in

1)
cat $arch
;;
2)
nano $arch
;;
3)
ls -l $arch
;;
*)
echo "Salir"
;;
esac

else
echo "ingrese solo un parámetro"
	exit

fi
