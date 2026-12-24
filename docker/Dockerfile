FROM python:3.11-alpine

# 1. Создаем системного пользователя и группу
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

# 2. Устанавливаем системные зависимости. 
# libpq нужен для работы, а build-base и postgresql-dev — только для СБОРКИ (удаляем их в конце)
RUN apk upgrade --no-cache && \
    apk add --no-cache libpq && \
    apk add --no-cache --virtual .build-deps build-base postgresql-dev

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    POETRY_VERSION=2.0.1 \
    POETRY_VIRTUALENVS_CREATE=false

# 3. Назначаем рабочую папку и СРАЗУ делаем её владельцем нашего пользователя
WORKDIR /app
RUN chown appuser:appgroup /app

# 4. Копируем зависимости
COPY --chown=appuser:appgroup pyproject.toml poetry.lock ./

# 5. Ставим библиотеки от имени root, удаляем poetry и временные зависимости сборки (.build-deps)
RUN pip install --no-cache-dir "poetry==$POETRY_VERSION" && \
    poetry install --no-root --no-interaction --no-ansi --only main && \
    pip uninstall -y poetry && \
    apk del --no-cache .build-deps

# 6. Копируем исходный код
COPY --chown=appuser:appgroup main.py .

EXPOSE 8000

# 7. Включаем безопасного пользователя (ОБЯЗАТЕЛЬНО перед запуском)
USER 1000

ENV UVICORN_WORKERS=4
CMD ["sh", "-c", "uvicorn main:app --host 0.0.0.0 --port 8000 --workers $UVICORN_WORKERS"]
