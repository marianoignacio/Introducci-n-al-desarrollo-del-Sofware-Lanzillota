from flask import Flask
# obligatorio
from flask import render_template

app = Flask(__name__)

# ? Necesariio para mostrar contenido en un aplicativo
@app.route('/')
# Punto de entrada
def home():
    #?Esto me retorna a una página con el texto Hellos 
    #return 'Hellos'
    # opciones={
    #     'opcion 1':'Opcion uno'
    # }
     return render_template('index.html', mensaje="Hila soy nuevo")

if __name__ == '__main__':
    app.run("localhost", port=5002, debug=True)