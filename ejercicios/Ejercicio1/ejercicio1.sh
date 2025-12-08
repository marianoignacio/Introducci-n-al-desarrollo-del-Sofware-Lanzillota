#!/bin/bash

cd .
mkdir Ejercicio1
cd Ejercicio1
touch datos_personales.txt
cat datos_personales.txt
echo "28.764.999;Bruno;gutierrez;soltero;36" >> datos_personales.txt
echo "22.222.222;Alberto;Garcia;casado;55" >> datos_personales.txt
echo "33.333.333;Claudia;Riccio;soltera;40" >> datos_personales.txt
echo "55.555.555;Soledad;Villamil;soltera;24" >> datos_personales.txt
cat ./datos_personales.txt
