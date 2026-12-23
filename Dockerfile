FROM python:3.10-slim

WORKDIR /app

COPY . .

RUN pip install -r requirements.txt

CMD ["python", "app.py"]

# FROM python:3.12-slim AS build
# WORKDIR /build
# COPY requirements.txt .
# RUN pip install --no-cache-dir --prefix=/install -r requirements.txt
