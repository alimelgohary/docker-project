# 1
FROM python:3.11-alpine as builder
WORKDIR /bulld

RUN apk add --no-cache libpq
COPY requirements.txt .
RUN pip install --user --no-cache-dir -r requirements.txt

# 2
FROM python:3.11-alpine AS runtime
RUN apk add --no-cache libpq

RUN addgroup -S appgroup && adduser -S appuser -G appgroup

WORKDIR /app

COPY --from=builder /root/.local /home/appuser/.local
ENV PATH=/home/appuser/.local/bin:$PATH

COPY flask_app.py .

RUN chown -R appuser:appgroup /app

USER appuser
EXPOSE 8000

HEALTHCHECK --interval=30s --timeout=10s --start-period=20s --retries=3 \
    CMD wget -qO- http://127.0.0.1:8000/api/health || exit 1

CMD ["gunicorn", "-w", "2", "-b", "0.0.0.0:8000", "flask_app:app"]