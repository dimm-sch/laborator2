# Folosim imaginea oficială Ubuntu
FROM ubuntu:latest
# Actualizăm pachetele și instalăm utilitarele necesare
RUN apt update && apt install -y python3
# Setăm directorul de lucru
WORKDIR /app
# Copiem fișierul main.py în container
COPY main.py .
# Executăm programul Python la pornirea containerului
CMD ["python3", "main.py"]
