#!/bin/bash

x=1
while [ $x -le 5 ]
do
  echo "Bienvenido vez número: $x"
  x=$(( $x + 1 ))
done
