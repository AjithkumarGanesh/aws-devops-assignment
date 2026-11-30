# Docker Developer Handover Application

A small Python Flask application supplied by the developer for DevOps containerization practice.

## Application details

- **Language:** Python
- **Framework:** Flask
- **Default port:** 5000
- **Startup command:** `python -m app.main`
- **Health endpoint:** `GET /health`
- **Expected health response:** HTTP `200` with plain-text body `OK`
- **Root endpoint:** `GET /` returns application information as JSON

## Runtime configuration

| Variable | Default | Purpose |
|---|---|---|
| `PORT` | `5000` | Port on which Flask listens |
| `APP_ENV` | `development` | Environment label returned by `/` |

No credentials or secrets are required by this sample application.

## Run locally (developer instructions)

Use Python 3.10 or newer.

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements-dev.txt
python -m app.main
```

In another terminal:

```bash
curl http://localhost:5000/
curl http://localhost:5000/health
```

The health endpoint should return:

```text
OK
```

## Run tests

```bash
pip install -r requirements-dev.txt
python -m pytest -v
```

## Handover notes for DevOps

1. Build and run this application as a container.
2. The application must listen on `0.0.0.0` inside the container.
3. The default application port is `5000`; it can be overridden with `PORT`.
4. Configure the container health check to request `/health`.
5. The expected health response is HTTP `200` and body `OK`.
6. Do not add secrets to the source repository or container image.

The developer has intentionally not supplied a Dockerfile. Creating and optimizing it is the DevOps engineer's task.
