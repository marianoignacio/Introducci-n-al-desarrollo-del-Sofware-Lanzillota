#!/bin/bash
opc=0

while [ "$opc" != "6" ]; do
    echo "1- crear entorno"
    echo "2- correr archivo"
    echo "3- lista por padron"
    echo "4- lista por nota"
    echo "5- informacion del padron"
    echo "6- salir"
    read opc
    case $opc in
    1) echo "crear entorno "
        mkdir -p "$HOME/Escritorio/EPNro1"
        echo "se creo la carpeta"
        
        EPNro1="$HOME/Escritorio/EPNro1"
        

        mkdir -p "$EPNro1/entrada"
        mkdir -p "$EPNro1/salida"
        mkdir -p "$EPNro1/procesado"
        
        salida="$EPNro1/salida"
        entrada="$EPNro1/entrada"
        procesado="$EPNro1/procesado"
    ;;
    2) echo "correr archivo "
        EPNro1="$HOME/Escritorio/EPNro1"
        mv "$HOME/Escritorio/consolidar.sh" "$EPNro1/"
        chmod +x $EPNro1/consolidar.sh
        "$EPNro1/consolidar.sh" &

        
    ;;
    3) echo "lista por padron"
        archivo="$salida/FILEsalida.txt"
        if [ -f "$archivo" ]; then
            sort -t, -k2 -n "$archivo"
        else
            echo "No hay archivos en la salida $salida."
        fi
    ;;
    4)  echo "listado por nota"
        archivo="$salida/FILEsalida.txt"
        if [ -f "$archivo" ]; then
            sort -t, -k4 -n "$archivo"
        else
            echo "No hay archivos en la salida $salida."
        fi
    ;;
    5) echo "ingresar padron"
        archivo="$salida/FILEsalida.txt"
        read padron
        info_alum=$(grep -w "$padron" "$archivo")
        if [ -n "$info_alum" ]; then 
            echo "$info_alum"
        else 
            echo "padron inextistente"
        fi
    ;;
    esac
done
