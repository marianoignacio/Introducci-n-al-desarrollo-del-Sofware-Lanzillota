#!/bin/bash

cat ./Ejercicio1/datos_personales.txt
cp ./Ejercicio1/datos_personales.txt ./Ejercicio1/datos_personales_modif.txt
sed -i "s/soltero/casado/g" ./Ejercicio1/datos_personales_modif.txt

grep -o '[A-Za-z]' ./Ejercicio1/datos_personales_modif.txt | wc -l 

