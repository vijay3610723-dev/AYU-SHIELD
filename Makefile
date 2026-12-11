.PHONY: help install dev test test-backend build up down clean

help:
	@echo "AYU-SHIELD AI — Development Commands:"
	@echo "  make install       Install backend and frontend dependencies"
	@echo "  make dev-backend   Run FastAPI backend server locally"
	@echo "  make dev-frontend  Run React Vite frontend locally"
	@echo "  make test          Run full test suite (unit + pipeline)"
	@echo "  make up            Start entire stack via Docker Compose"
	@echo "  make down          Stop Docker Compose containers"

install:
	python -m venv .venv
	.venv/bin/pip install -r backend/requirements.txt
	.venv/bin/pip install langgraph langchain-core
	cd frontend && npm install

dev-backend:
	.venv/bin/uvicorn backend.app.main:app --host 0.0.0.0 --port 8000 --reload

dev-frontend:
	cd frontend && npm run dev

test:
	.venv/bin/python -m pytest backend/tests/test_api.py -v

up:
	docker compose up --build -d

down:
	docker compose down -v
