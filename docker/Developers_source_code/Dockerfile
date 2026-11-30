# Stage 1: Build dependencies
FROM python:3.12-slim AS builder

WORKDIR /app

COPY requirements.txt .

RUN python -m venv /opt/venv && \
    /opt/venv/bin/pip install --no-cache-dir -r requirements.txt


# Stage 2: Final runtime image
FROM python:3.12-slim

RUN apt-get update && apt-get install -y libzstd1

WORKDIR /app

ENV PATH="/opt/venv/bin:$PATH"
ENV PORT=5000
ENV APP_ENV=production

RUN useradd --create-home --shell /usr/sbin/nologin appuser

COPY --from=builder /opt/venv /opt/venv
COPY app/ ./app/

USER appuser

EXPOSE 5000

CMD ["python", "-m", "app.main"]
