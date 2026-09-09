FROM python:3.11-alpine

RUN apk update && apk upgrade --no-cache

WORKDIR /app

RUN pip install --no-cache-dir fastapi uvicorn 

RUN addgroup -S appgroup && adduser -S appuser -G appgroup 

RUN chown -R appuser:appgroup /app 

USER appuser

COPY main.py .

EXPOSE 8000

CMD ["uvicorn","main:app","--host","0.0.0.0","--port","8000"]

