#!/bin/bash

echo -e  "Ingrese un nombre de un archivo o directorio:  \n"

read p

if [ -f $p ]; then
	echo "es un archivo"
	cat $p
elif [ -d $p ]; then
	echo "es un directorio"
	ls -a $p
else
	echo "No es un archio ni directorio"
fi
