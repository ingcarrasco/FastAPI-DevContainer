# Usamos una versión ligera de Python
FROM python:3.14.2-slim

# Establecemos el directorio de trabajo dentro del contenedor
WORKDIR /code

# Copiamos los requisitos primero para aprovechar la caché de Docker
COPY ./requirements.txt /code/requirements.txt

# Instalamos las dependencias
RUN pip install --no-cache-dir --upgrade -r /code/requirements.txt

# Copiamos el código (aunque el volumen lo sobrescribirá en dev, es buena práctica para prod)
COPY ./app /code/app

# Comando para ejecutar la app. 
# NOTA: --reload es vital para el modo desarrollo
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]