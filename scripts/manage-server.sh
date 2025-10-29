#!/bin/bash

# Скрипт для управления сервером Valheim
# Использование: ./manage-server.sh [команда]

COMPOSE_FILE="docker-compose.yml"
ENV_FILE=".env"

# Цвета для вывода
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Функция для вывода цветного текста
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_header() {
    echo -e "${BLUE}==== $1 ====${NC}"
}

# Проверка наличия Docker и Docker Compose
check_requirements() {
    if ! command -v docker &> /dev/null; then
        print_error "Docker не установлен. Установите Docker Desktop для Mac."
        exit 1
    fi
    
    if ! docker compose version &> /dev/null; then
        print_error "Docker Compose не найден. Обновите Docker Desktop."
        exit 1
    fi
}

# Создание .env файла из примера
setup_env() {
    if [ ! -f "$ENV_FILE" ]; then
        if [ -f ".env.example" ]; then
            cp .env.example .env
            print_status "Создан файл .env из .env.example"
            print_warning "Отредактируйте .env файл перед запуском сервера"
        else
            print_error "Файл .env.example не найден"
            exit 1
        fi
    fi
}

# Запуск сервера
start_server() {
    print_header "Запуск сервера Valheim"
    check_requirements
    setup_env
    
    print_status "Создание необходимых директорий..."
    mkdir -p data/{config,saves,server,logs}
    mkdir -p {mods,configs}
    
    print_status "Запуск контейнера..."
    docker compose up -d
    
    if [ $? -eq 0 ]; then
        print_status "Сервер запущен успешно!"
        print_status "Логи: docker compose logs -f"
        print_status "Статус: docker compose ps"
    else
        print_error "Ошибка при запуске сервера"
        exit 1
    fi
}

# Остановка сервера
stop_server() {
    print_header "Остановка сервера Valheim"
    docker compose down
    print_status "Сервер остановлен"
}

# Перезапуск сервера
restart_server() {
    print_header "Перезапуск сервера Valheim"
    docker compose restart
    print_status "Сервер перезапущен"
}

# Обновление сервера
update_server() {
    print_header "Обновление сервера Valheim"
    print_status "Загрузка обновлений..."
    docker compose pull
    
    print_status "Перезапуск с обновлениями..."
    docker compose up -d
    
    print_status "Сервер обновлен и перезапущен"
}

# Просмотр логов
show_logs() {
    print_header "Логи сервера Valheim"
    docker compose logs -f valheim-server
}

# Статус сервера
show_status() {
    print_header "Статус сервера Valheim"
    docker compose ps
    echo ""
    print_status "Использование ресурсов:"
    docker stats --no-stream valheim-server 2>/dev/null || print_warning "Контейнер не запущен"
}

# Создание бэкапа
create_backup() {
    print_header "Создание бэкапа"
    
    BACKUP_DIR="backups/manual"
    TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
    
    mkdir -p "$BACKUP_DIR"
    
    print_status "Создание бэкапа мира..."
    if [ -d "data/saves" ]; then
        tar -czf "$BACKUP_DIR/valheim_world_$TIMESTAMP.tar.gz" -C data saves/
        print_status "Бэкап создан: $BACKUP_DIR/valheim_world_$TIMESTAMP.tar.gz"
    else
        print_warning "Папка с сохранениями не найдена"
    fi
}

# Консоль сервера
server_console() {
    print_header "Консоль сервера Valheim"
    print_warning "Для выхода используйте Ctrl+C"
    docker compose exec valheim-server bash
}

# Установка модов
install_mods() {
    print_header "Установка модов"
    
    if [ -f "mods/install-popular-mods.sh" ]; then
        chmod +x mods/install-popular-mods.sh
        ./mods/install-popular-mods.sh
    else
        print_warning "Скрипт установки модов не найден"
        print_status "Поместите .dll файлы модов в папку mods/"
    fi
}

# Показать помощь
show_help() {
    echo "Использование: $0 [команда]"
    echo ""
    echo "Доступные команды:"
    echo "  start     - Запустить сервер"
    echo "  stop      - Остановить сервер"
    echo "  restart   - Перезапустить сервер"
    echo "  update    - Обновить и перезапустить сервер"
    echo "  logs      - Показать логи сервера"
    echo "  status    - Показать статус сервера"
    echo "  backup    - Создать бэкап мира"
    echo "  console   - Подключиться к консоли сервера"
    echo "  mods      - Установить популярные моды"
    echo "  help      - Показать эту справку"
    echo ""
    echo "Примеры:"
    echo "  $0 start"
    echo "  $0 logs"
    echo "  $0 backup"
}

# Основная логика
case "$1" in
    start)
        start_server
        ;;
    stop)
        stop_server
        ;;
    restart)
        restart_server
        ;;
    update)
        update_server
        ;;
    logs)
        show_logs
        ;;
    status)
        show_status
        ;;
    backup)
        create_backup
        ;;
    console)
        server_console
        ;;
    mods)
        install_mods
        ;;
    help|--help|-h)
        show_help
        ;;
    *)
        print_error "Неизвестная команда: $1"
        echo ""
        show_help
        exit 1
        ;;
esac