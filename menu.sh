#!/bin/bash
condicion="True"
if [[ $# -lt 1 ]]; then
	echo "Primero establecé un nombre para la variable de entorno FILLNAME en el segundo parámetro "
	echo "Volvé a ejecutar el comando"
	exit 0
elif [[ $1 == "-d" ]]; then
	if pgrep -f consolidar.sh > /dev/null; then
	 pkill -f consolidar.sh
	else
	 echo "No está corriendo consolidar.sh"
	fi
	rm -rf "$HOME/EPNro1"
	echo "Proceso en background y entorno borrado correctamente"
	exit 1
else
	FILLNAME=$1
	echo -e "El nombre de la variable es $FILLNAME"
	export $FILLNAME=FILLNAME
fi
if [[ -n $FILLNAME ]]; then
 while [[ "$condicion" = "True" ]] do
  echo "================MENU================="
  echo "Escriba que opción quiere ejecutar:"
  echo "Opción 1) Crea el entorno"
  echo "Opción 2) Corre el proceso"
  echo "Opción 3) Mostrar por pantalla el listado de alumnos"
  echo "Opción 4) Mostrar las 10 notas más altas"
  echo "Opción 5) Mostrar información de un padrón"
  echo "Opción 6) SALIR"
  echo "--------------------------------------"
 read opcion
 ARCHIVO="$HOME/EPNro1/salida/$FILLNAME.txt"
 DIRECTORIO="$HOME/EPNro1"
 case $opcion in
   1)
	cd
	if [[ -d $DIRECTORIO ]]; then
	 echo "El entorno ya está creado"
	else
	 mkdir EPNro1
	 cd EPNro1
	 mkdir salida entrada procesado
	 echo "Se creó la carpeta EPNro1 y adentro las carpetas: entrada, salida y procesado"
	 ls -a
	 cp "$HOME/datos_personales.txt" "$HOME/EPNro1/entrada/hoja1.txt"
	fi
   ;;
   2)
	cd
	if [[ -d $DIRECTORIO ]]; then
	 echo "El directorio $DIRECTORIO existe."
	 cd EPNro1
	 touch consolidar.sh
	 echo -e "#!/bin/bash\nwhile true; do\n  for archivo in \"\$HOME/EPNro1/entrada/\"*.txt; do\n    if [[ -f \"\$archivo\" ]]; then\n      cd /home/nach/EPNro1/salida\n      touch "$FILLNAME".txt\n      cat \"\$archivo\" >> /home/nach/EPNro1/salida/"$FILLNAME".txt\n      mv \"\$archivo\" /home/nach/EPNro1/procesado/\n    fi\n  done\n  sleep 2\n done" > "$HOME/EPNro1/consolidar.sh"
	 pwd
	 chmod +x "$HOME/EPNro1/consolidar.sh"
	 bash $HOME/EPNro1/consolidar.sh &
	 echo "La información se completó correctamente"
	 #pkill consolidar.sh
	else
	 echo "El directorio $DIRECTORIO no existe tenés que ejecutar la opción 1 primero"
	 exit
	fi
   ;;
   3)
	echo -e "LISTADO DE LOS ALUMNOS:\n"
	if [[ -f $ARCHIVO ]]; then
	 sort -t ';' -k 1 "$HOME/EPNro1/salida/$FILLNAME.txt"
	else
	 echo "El archivo no exite, tenés que ejecutar las anteriores opciones antes"
	fi
   ;;
   4)
	echo "LOS 10 ALUMNOS CON LAS MEJORES NOTAS:"
	if [[ -f $ARCHIVO ]]; then
	 head -n 10 "$HOME/EPNro1/salida/$FILLNAME.txt" | sort -t ';' -k 5 -r  "$HOME/EPNro1/salida/$FILLNAME.txt"
	else
	 echo "El archivo no exite, tenés que ejecutar las anteriores opciones antes"
	fi
   ;;
   5)
	echo "Ingrese un número de padrón"
	read padron
	grep $padron "$HOME/EPNro1/salida/$FILLNAME.txt"
   ;;
   6)
	echo "Salgo del menú"
	condicion="False"
	exit
  esac
 done
else
	echo "Defina un nombre de FILLNAME"
fi
