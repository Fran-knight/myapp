# Usa la imagen oficial de Python como base
FROM python:3.11-slim

# Establece el directorio de trabajo dentro del contenedor
WORKDIR /app

# Copia todos los archivos de tu proyecto al contenedor
COPY . /app

# Instala Flask (o dependencias si tienes requirements.txt)
RUN pip install --no-cache-dir flask

# Expone el puerto 5000 (donde Flask correrá)
EXPOSE 5000

# Comando para ejecutar la app
CMD ["python", "app.py"]
