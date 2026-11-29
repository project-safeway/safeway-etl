FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app/etl

COPY etl/requirements.txt ./requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

COPY etl/main.py ./main.py
COPY etl/src ./src

RUN useradd --create-home --shell /usr/sbin/nologin etluser \
    && mkdir -p /app/etl/data/raw /app/etl/logs \
    && chown -R etluser:etluser /app

USER etluser

ENTRYPOINT ["python", "main.py"]
