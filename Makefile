all : up

up:
	@docker compose -f ./srcs/docker-compose.yml up --build -d

down:
	@docker compose -f ./srcs/docker-compose.yml down -v

stop:
	@docker compose -f ./srcs/docker-compose.yml stop

start:
	@docker compose -f ./srcs/docker-compose.yml start

status:
	@docker compose -f ./srcs/docker-compose.yml ps

status_all:
	@docker compose -f ./srcs/docker-compose.yml ps -all

re: down up

.PHONY: up down stop start status status_all re
