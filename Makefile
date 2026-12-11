.PHONY: boot up down logs

boot:
	@test -f .env || cp .env.example .env
	docker compose up -d --build

up: 
	docker compose up -d

down:
	docker compose down

logs: 
	docker compose logs -f