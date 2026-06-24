.PHONY: help install test lint format docker-build docker-run clean

PYTHON ?= python3
PIP ?= pip

help:
	@echo "Targets:"
	@echo "  install       Install dependencies from requirements.txt"
	@echo "  test          Run the test suite"
	@echo "  lint          Run ruff linter (if installed)"
	@echo "  format        Format code with ruff (if installed)"
	@echo "  docker-build  Build the Docker image"
	@echo "  docker-run    Run the Docker container interactively"
	@echo "  clean         Remove Python cache and build artifacts"

install:
	$(PIP) install -r requirements.txt

test:
	$(PYTHON) -m pytest test/

lint:
	$(PYTHON) -m ruff check src test

format:
	$(PYTHON) -m ruff format src test

docker-build:
	docker build -t ai-paper .

docker-run:
	docker run --rm -it -v "$(PWD):/app" ai-paper

clean:
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name '*.py[co]' -delete 2>/dev/null || true
	rm -rf .pytest_cache .ruff_cache .mypy_cache dist build *.egg-info
