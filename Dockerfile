# --------- Builder Stage ----------
FROM python:3.10-slim AS builder

WORKDIR /app

COPY app/ /app

RUN pip install --no-cache-dir flask pytest

# --------- Runtime Stage ----------
FROM python:3.10-slim

WORKDIR /app

# Create non-root user
RUN useradd -m appuser

COPY --from=builder /app /app

USER appuser

EXPOSE 5000

CMD ["python", "app.py"]