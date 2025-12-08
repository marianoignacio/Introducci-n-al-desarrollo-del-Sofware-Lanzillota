#!/bin/bash

##Fijarte si tengo python instalado
if python3 --version ; then
echo "Python installed"

else
## SI no lo tiene installa python
echo "Python will be installed"
sudo apt install python3
fi

if pip3 --version ; then 
echo "Pip installed"
else 
echo "Pip will be installed"
sudo apt install python3-pip
fi

sudo apt install python3.12-venv

##crea las carpetas
mkdir EjPractico2 
cd EjPractico2/
mkdir TP2-IDS
cd /$HOME/EjPractico2/TP2-IDS
mkdir .venv
mkdir static
mkdir templates
touch app.py
cd /$HOME/EjPractico2/TP2-IDS/static
mkdir css
mkdir images
cd /$HOME/EjPractico2/TP2-IDS/

#Crea el entorno virtual
python3 -m venv .venv
#activa el entrono virtual
source .venv/bin/activate
#DEntro del entorno virtual instala flask
pip3 install Flask
pip install Flask-Mail
pip install python-dotenv
touch .env
