FROM python:3.13-slim
WORKDIR /app
COPY *.zip /tmp/paquete/
RUN python -c "import glob,zipfile; z=glob.glob('/tmp/paquete/*.zip'); assert len(z)==1, 'Debe haber un solo .zip en el repositorio'; zipfile.ZipFile(z[0]).extractall('/tmp/codigo')" \
 && cd /tmp/codigo/escaner-altcoins \
 && cp -r escaner config requirements.txt /app/ \
 && pip install --no-cache-dir -r /app/requirements.txt
ENV PYTHONUNBUFFERED=1
CMD ["python", "-m", "escaner"]
