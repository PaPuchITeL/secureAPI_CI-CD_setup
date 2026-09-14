FROM python:3.11-alpine

RUN addgroup -S appgroup && adduser -S appuser -G appgroup


RUN apk upgrade --no-cache && \
    apk add --no-cache libpq

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    POETRY_VERSION=2.0.1 \
    POETRY_VIRTUALENVS_CREATE=false

WORKDIR /app

COPY pyproject.toml poetry.lock ./

RUN pip install --no-cache-dir "poetry==$POETRY_VERSION" && \
    poetry install --no-root --no-interaction --no-ansi --only main && \
    pip uninstall -y poetry 

# Копируем код с правильными правами
COPY --chown=appuser:appgroup . .

USER appuser

EXPOSE 8000

ENV UVICORN_WORKERS=4
CMD ["sh", "-c", "uvicorn main:app --host 0.0.0.0 --port 8000 --workers $UVICORN_WORKERS"]