.PHONY: help dev prod stop logs shell migrate createsuperuser test clean

help:  ## Show this help message
	@echo "Django Evaluation API - Available Commands:"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

dev:  ## Start development environment with hot reload
	docker compose -f docker-compose.dev.yml up --build

dev-bg:  ## Start development environment in background
	docker compose -f docker-compose.dev.yml up --build -d
	@echo "Waiting for services..."
	@sleep 10
	@docker compose -f docker-compose.dev.yml exec web python manage.py create_initial_users

prod:  ## Start production environment
	docker compose up --build

prod-bg:  ## Start production environment in background
	docker compose up --build -d

stop:  ## Stop all containers
	docker compose -f docker-compose.dev.yml down
	docker compose down

restart:  ## Restart containers
	$(MAKE) stop
	$(MAKE) dev-bg

logs:  ## View logs from web container
	docker compose -f docker-compose.dev.yml logs -f web

logs-all:  ## View logs from all containers
	docker compose -f docker-compose.dev.yml logs -f

shell:  ## Access Django shell
	docker compose -f docker-compose.dev.yml exec web python manage.py shell

bash:  ## Access container bash
	docker compose -f docker-compose.dev.yml exec web bash

migrate:  ## Run database migrations
	docker compose -f docker-compose.dev.yml exec web python manage.py migrate

makemigrations:  ## Create new migrations
	docker compose -f docker-compose.dev.yml exec web python manage.py makemigrations

createsuperuser:  ## Create a superuser
	docker compose -f docker-compose.dev.yml exec web python manage.py createsuperuser

create-users:  ## Create initial test users
	docker compose -f docker-compose.dev.yml exec web python manage.py create_initial_users

test:  ## Run tests
	docker compose -f docker-compose.dev.yml exec web python manage.py test

dbshell:  ## Access PostgreSQL shell
	docker compose -f docker-compose.dev.yml exec db psql -U postgres -d eval_django

clean:  ## Remove containers, volumes, and images
	docker compose -f docker-compose.dev.yml down -v
	docker compose down -v

install-local:  ## Install dependencies locally (without Docker)
	python3 -m venv venv
	. venv/bin/activate && pip install poetry && poetry install

run-local:  ## Run server locally (requires install-local first)
	. venv/bin/activate && python manage.py runserver

format:  ## Format code with black (if installed)
	docker compose -f docker-compose.dev.yml exec web black .

lint:  ## Lint code with flake8 (if installed)
	docker compose -f docker-compose.dev.yml exec web flake8 .
