FROM python:3.11-alpine

# Обновляем системные пакеты, обновляем pip/setuptools (частый источник CVE) и создаем пользователя
RUN apk update && apk upgrade --no-cache \
    && pip install --no-cache-dir --upgrade pip setuptools wheel \
    && adduser -D -u 1001 appuser

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .
RUN chown -R appuser:appuser /app

USER 1001
EXPOSE 5000
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]
