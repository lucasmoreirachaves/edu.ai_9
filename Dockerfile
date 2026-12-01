# EDU.AI — imagem para o Railway (ou qualquer serviço que rode Docker)
FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

COPY server/requirements.txt server/requirements.txt
RUN pip install -r server/requirements.txt

COPY server server
COPY web web

# O banco (edu.db) e os uploads ficam no volume do Railway (RAILWAY_VOLUME_MOUNT_PATH, ex.: /data).
# Um único processo: o SQLite e as tarefas em segundo plano não devem rodar em vários workers.
WORKDIR /app/server
CMD ["sh", "-c", "uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-8000} --proxy-headers --forwarded-allow-ips='*'"]
