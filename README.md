# FastAPI-template-repository

[![Lint and run tests](https://github.com/troyan-dy/FastAPI-template-repository/actions/workflows/lint_and_test.yml/badge.svg)](https://github.com/troyan-dy/FastAPI-template-repository/actions/workflows/lint_and_test.yml)

Minimal template repository for building a FastAPI service with Docker Compose, async tests, strict type checking (`mypy`), and code quality tooling (`flake8`, `wemake-python-styleguide`, `black`, `isort`).

## Requirements

- Python 3.14
- Docker & Docker Compose (optional, for containerized runs)

## Project Structure

```text
app/                 # FastAPI application and routers
tests/               # Async pytest test suite
Dockerfile           # Production container image
docker-compose.yml   # Local Docker Compose setup
Makefile             # Common development commands
```

## Quickstart

### Local development

Install dependencies:
```bash
make setup
```

Run the server locally:
```bash
python3.14 -m app.app
```

### Docker Compose

Start and stop the service:
```bash
make start
make stop
```

## Commands

| Command | Description |
| --- | --- |
| `make setup` | Install runtime and development dependencies |
| `make test` | Run the `pytest` suite |
| `make lint` | Run `mypy` and `flake8` (`E`, `W`, `F`, `C90`) |
| `make wps` | Run `wemake-python-styleguide` checks |
| `make format` | Format code with `black` and `isort` |
| `make start` | Build and start the service via Docker Compose |
| `make stop` | Stop the Docker Compose stack |

## Usage

```bash
curl -X GET http://localhost:8000/ping
```

Response:
```text
pong
```
