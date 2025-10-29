# Makefile для управления сервером Valheim

.PHONY: help start stop restart update logs status backup console mods clean

# Переменные
COMPOSE_FILE = docker-compose.yml
CONTAINER_NAME = valheim-server

# Цвета для вывода
GREEN = \033[0;32m
YELLOW = \033[1;33m
RED = \033[0;31m
NC = \033[0m

help: ## Показать справку
	@echo "$(GREEN)Valheim Server Management$(NC)"
	@echo ""
	@echo "Доступные команды:"
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  $(YELLOW)%-12s$(NC) %s\n", $$1, $$2}' $(MAKEFILE_LIST)

start: ## Запустить сервер
	@echo "$(GREEN)Запуск сервера Valheim...$(NC)"
	@if [ ! -f .env ]; then \
		cp .env.example .env; \
		echo "$(YELLOW)Создан .env файл. Отредактируйте его перед запуском!$(NC)"; \
	fi
	@mkdir -p data/{config,saves,server,logs} mods configs
	@docker compose up -d
	@echo "$(GREEN)Сервер запущен!$(NC)"

stop: ## Остановить сервер
	@echo "$(GREEN)Остановка сервера...$(NC)"
	@docker compose down
	@echo "$(GREEN)Сервер остановлен$(NC)"

restart: ## Перезапустить сервер
	@echo "$(GREEN)Перезапуск сервера...$(NC)"
	@docker compose restart
	@echo "$(GREEN)Сервер перезапущен$(NC)"

update: ## Обновить сервер
	@echo "$(GREEN)Обновление сервера...$(NC)"
	@docker compose pull
	@docker compose up -d
	@echo "$(GREEN)Сервер обновлен$(NC)"

logs: ## Показать логи
	@docker compose logs -f $(CONTAINER_NAME)

status: ## Показать статус
	@echo "$(GREEN)Статус контейнеров:$(NC)"
	@docker compose ps
	@echo ""
	@echo "$(GREEN)Использование ресурсов:$(NC)"
	@docker stats --no-stream $(CONTAINER_NAME) 2>/dev/null || echo "$(YELLOW)Контейнер не запущен$(NC)"

backup: ## Создать бэкап
	@echo "$(GREEN)Создание бэкапа...$(NC)"
	@mkdir -p backups/manual
	@if [ -d data/saves ]; then \
		tar -czf backups/manual/valheim_world_$$(date +%Y%m%d_%H%M%S).tar.gz -C data saves/; \
		echo "$(GREEN)Бэкап создан в backups/manual/$(NC)"; \
	else \
		echo "$(YELLOW)Папка с сохранениями не найдена$(NC)"; \
	fi

console: ## Подключиться к консоли
	@echo "$(GREEN)Подключение к консоли сервера...$(NC)"
	@docker compose exec $(CONTAINER_NAME) bash

mods: ## Показать информацию о модах
	@echo "$(GREEN)Информация о модах:$(NC)"
	@if [ -f mods/README_MODS.md ]; then \
		cat mods/README_MODS.md; \
	else \
		echo "$(YELLOW)Файл с информацией о модах не найден$(NC)"; \
		echo "Поместите .dll файлы модов в папку mods/"; \
	fi

clean: ## Очистить данные (ОСТОРОЖНО!)
	@echo "$(RED)ВНИМАНИЕ: Это удалит ВСЕ данные сервера!$(NC)"
	@echo "Нажмите Ctrl+C для отмены, Enter для продолжения"
	@read
	@docker compose down -v
	@sudo rm -rf data/config/* data/saves/* data/server/* data/logs/*
	@echo "$(GREEN)Данные очищены$(NC)"

web: ## Запустить с веб-интерфейсом
	@echo "$(GREEN)Запуск с веб-интерфейсом...$(NC)"
	@docker compose --profile web up -d
	@echo "$(GREEN)Веб-интерфейс доступен на http://localhost:8080$(NC)"

# Команды для разработки
dev-logs: ## Показать детальные логи для отладки
	@docker compose logs -f --tail=100

dev-shell: ## Запустить shell в контейнере
	@docker compose exec $(CONTAINER_NAME) /bin/bash

dev-rebuild: ## Пересобрать и запустить
	@docker compose down
	@docker compose pull
	@docker compose up -d --force-recreate