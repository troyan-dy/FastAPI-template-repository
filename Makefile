PYTHON ?= python3.14

.PHONY: setup test lint wps format start stop

setup:
	$(PYTHON) -m pip install -r requirements.txt
	$(PYTHON) -m pip install -r requirements.dev.txt
test:
	$(PYTHON) -m pytest tests/

lint:
	$(PYTHON) -m mypy app/
	$(PYTHON) -m flake8 app/ tests/ --select=E,W,F,C90

wps:
	$(PYTHON) -m flake8 app/ tests/ --select=WPS

format:
	$(PYTHON) -m black app/ tests/
	$(PYTHON) -m isort app/ tests/

start:
	docker compose up -d --build  && docker compose logs -f
stop:
	docker compose down
