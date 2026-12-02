FROM python:3.12-slim

WORKDIR /app

# Sadece server.py (başka bağımlılık yok, hepsi standart kütüphane)
COPY server.py .
COPY requirements.txt .

EXPOSE 8080

CMD ["python", "server.py"]