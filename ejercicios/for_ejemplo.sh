
#como recorrer archivos de un directorio
for i in $(ls *.txt);
#ls *.txt muestra todos los archivos .txt
#mostrar el contenido
do
cat $i
done
