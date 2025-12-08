#!/bin/bash
salir=0

#COLORES PARA LOS MENSAJES
VERDE="\033[0;32m"
ROJO="\033[0;31m"
FONDO_AZUL="\e[44m"
AZUL="\033[1;34m"
VIOLETA="\e[0;35m"
SIN_COLOR="\033[0m" #Esto hace que no se repita para siempre sino que termine

echo_color() {
    color=$1 # Esto me dice que pasa en el primer parámetro
    mensaje=$2 # Esto me dice que pasa en el 2do parámetro
    echo -e "${color}${mensaje}${SIN_COLOR}"
}

prueba_color(){

echo_color $VERDE "VERDE"

echo_color $ROJO "ROJO"

echo_color $FONDO_AZUL "AZUL 1"

echo_color $AZUL "AZUL"

echo_color $VIOLETA "VIOLETA"

echo_color $SIN_COLOR "PRUEBA" 
}

crear_entorno(){

 mkdir TPFINAL
  cd ./TPFINAL

  mkdir APIRESTFUL
   cd ./APIRESTFUL

	#Parte del backend
     mkdir api
      cd api

       mkdir db
       mkdir static
       touch app.py
      cd ..
	#Parte del Front End

     mkdir front_app
      cd front_app
       mkdir static
       mkdir templates
       touch app.py

	cd ./static
	mkdir css
	mkdir images
	mkdir js
       cd ..

	cd ./templates
	touch index.html

       cd .. #estoy en static y voy a front_app
      cd .. #estoy en front_app y voy a APIRESTFUL

#VUELVO AL INICIO PARA NO INSTALAR EL ENTRONO VIRTUAL ACÁ
echo_color $VERDE "Entorno creado correctamente"
}

instalar_pip(){

echo_color $AZUL "Se instalará PIP"

	if pip3 --version ; then
	echo "Pip instalado"
	else
	echo "Pip debe instalares"
	sudo apt install python3-pip
	fi 


echo_color $VERDE "Se instaló PIP correctamente"
}

comandos_prueba(){
mkdir $1 #crear una carpeta que va a ser el primer parámetro
}

instalar_python(){
echo_color $AZUL "Se instalará PYTHON"
	if python3 --version ;then
         echo "Python instalado"
         else
         echo "Python debe instalarse"
         sudo apt install python3
         fi
echo_color $VERDE "Se instaló PYTHON correctamente"
}


comprobacion(){
pwd #Compruebo
}

instala_venv(){

#  entorno virtual en la carpeta .venv
sudo apt install python3.12-venv
echo_color $VERDE "Se creó el entorno virtual"
}

instala_flask(){
pipenv install Flask
echo_color $VERDE "Se intalo Flask"
}

activa_entorno(){
source .venv/bin/activate
echo_color $VERDE "SE ACTIVO"
}

desactivar_entorno(){
deactivate
echo_color $ROJO "SE DESACTIVO"
}

salir_menu() {
	salir=1
	echo_color $ROJO "Saliendo del programa"
}

while [[ $salir == 0 ]]; 
do
echo " "
echo_color $FONDO_AZUL "Ingrese una opción para hacer con el trabajo"

echo_color $VIOLETA  "^^^^^^^^^^ < MENU > ^^^^^^^^^^\n"

echo " 1)Crea el entorno local"
echo " 2)Instaladores"
echo " 3)Intalar complementos del entrono virtual"

	if [ "$1" == "-op" ]; then
	echo " 4) Prueba Colores "
	echo " 6) Comandos prueba"
	fi

echo " 5)Salir"


echo_color $VIOLETA  "==============================="

read -p $'\e[44m OPCION\033[0m : ' opcion
case $opcion in

1)
	crear_entorno
	comprobacion
;;

2)
	instalar_pip
	instalar_python
;;

3)
	instala_venv
;;

4)
#
	prueba_color
;;

5)
	salir_menu
;;
6)
	comandos_prueba
;;
esac
done
