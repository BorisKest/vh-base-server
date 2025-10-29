#!/bin/bash

# Улучшенный скрипт для автоматического скачивания и установки модов Valheim
# Использует конфигурационный файл mods.conf для настройки списка модов

set -e  # Остановить при ошибке

SCRIPT_DIR="$(dirname "$0")"
MODS_DIR="$SCRIPT_DIR"
CONFIG_FILE="$MODS_DIR/mods.conf"
TEMP_DIR="/tmp/valheim_mods"
LOG_FILE="$MODS_DIR/install.log"

# Цвета для вывода
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Функции логирования
log() {
    echo -e "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log_info() {
    log "${BLUE}[INFO]${NC} $1"
}

log_success() {
    log "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    log "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    log "${RED}[ERROR]${NC} $1"
}

# Загрузка конфигурации
load_config() {
    if [ -f "$CONFIG_FILE" ]; then
        source "$CONFIG_FILE"
        log_info "Конфигурация загружена из $CONFIG_FILE"
    else
        log_warning "Файл конфигурации не найден, используются значения по умолчанию"
        AUTO_DOWNLOAD=false
    fi
}

# Создание необходимых директорий
setup_directories() {
    mkdir -p "$TEMP_DIR"
    mkdir -p "$MODS_DIR/installed"
    mkdir -p "$MODS_DIR/backups"
    log_info "Директории созданы"
}

# Функция для скачивания мода с Thunderstore
download_mod() {
    local mod_name="$1"
    local author="$2"
    local package="$3"
    local version="$4"
    local filename="${package}.zip"
    
    if [ -z "$version" ]; then
        local download_url="${THUNDERSTORE_BASE_URL:-https://thunderstore.io/package/download}/${author}/${package}/latest/"
    else
        local download_url="${THUNDERSTORE_BASE_URL:-https://thunderstore.io/package/download}/${author}/${package}/${version}/"
    fi
    
    log_info "Скачиваем $mod_name ($author/$package)..."
    
    if curl -L --max-time "${DOWNLOAD_TIMEOUT:-60}" --max-filesize "${MAX_DOWNLOAD_SIZE:-50}M" \
            -o "$TEMP_DIR/$filename" "$download_url" 2>/dev/null; then
        log_success "$mod_name скачан успешно"
        return 0
    else
        log_error "Ошибка при скачивании $mod_name"
        return 1
    fi
}

# Функция для извлечения и установки мода
install_mod() {
    local filename="$1"
    local mod_name="$2"
    
    log_info "Устанавливаем $mod_name..."
    
    # Распаковываем во временную папку
    local extract_dir="$TEMP_DIR/extract_$(basename "$filename" .zip)"
    mkdir -p "$extract_dir"
    
    if unzip -q "$TEMP_DIR/$filename" -d "$extract_dir" 2>/dev/null; then
        # Ищем .dll файлы в архиве
        local dll_files=$(find "$extract_dir" -name "*.dll" -type f)
        
        if [ -n "$dll_files" ]; then
            echo "$dll_files" | while read -r dll_file; do
                local dll_name=$(basename "$dll_file")
                cp "$dll_file" "$MODS_DIR/$dll_name"
                log_success "Установлен: $dll_name"
            done
            
            # Записываем информацию об установленном моде
            echo "$mod_name|$(date)|$filename" >> "$MODS_DIR/installed/installed_mods.txt"
        else
            log_warning "В архиве $filename не найдены .dll файлы"
        fi
        
        rm -rf "$extract_dir"
    else
        log_error "Не удалось распаковать $filename"
        return 1
    fi
}

# Функция установки модов на основе конфигурации
install_configured_mods() {
    log_info "Начинаем установку модов согласно конфигурации..."
    
    local installed_count=0
    
    # Проверяем каждый мод из конфигурации
    if [ "${EQUIPMENT_AND_QUICK_SLOTS:-false}" = "true" ]; then
        if download_mod "Equipment and Quick Slots" "RandyKnapp" "EquipmentAndQuickSlots" ""; then
            install_mod "EquipmentAndQuickSlots.zip" "Equipment and Quick Slots"
            ((installed_count++))
        fi
    fi
    
    if [ "${CRAFT_FROM_CONTAINERS:-false}" = "true" ]; then
        if download_mod "Craft From Containers" "aedenthorn" "CraftFromContainers" ""; then
            install_mod "CraftFromContainers.zip" "Craft From Containers"
            ((installed_count++))
        fi
    fi
    
    if [ "${PLANT_EVERYTHING:-false}" = "true" ]; then
        if download_mod "Plant Everything" "advize" "PlantEverything" ""; then
            install_mod "PlantEverything.zip" "Plant Everything"
            ((installed_count++))
        fi
    fi
    
    if [ "${MASS_FARMING:-false}" = "true" ]; then
        if download_mod "Mass Farming" "k942" "MassFarming" ""; then
            install_mod "MassFarming.zip" "Mass Farming"
            ((installed_count++))
        fi
    fi
    
    if [ "${BUILD_SHARE:-false}" = "true" ]; then
        if download_mod "Build Share" "Smoothbrain" "BuildShare" ""; then
            install_mod "BuildShare.zip" "Build Share"
            ((installed_count++))
        fi
    fi
    
    if [ "${GIZMO:-false}" = "true" ]; then
        if download_mod "Gizmo" "ComfyMods" "Gizmo" ""; then
            install_mod "Gizmo.zip" "Gizmo"
            ((installed_count++))
        fi
    fi
    
    if [ "${EPIC_LOOT:-false}" = "true" ]; then
        if download_mod "Epic Loot" "RandyKnapp" "EpicLoot" ""; then
            install_mod "EpicLoot.zip" "Epic Loot"
            ((installed_count++))
        fi
    fi
    
    if [ "${CLOCK:-false}" = "true" ]; then
        if download_mod "Clock" "Aedenthorn" "Clock" ""; then
            install_mod "Clock.zip" "Clock"
            ((installed_count++))
        fi
    fi
    
    log_success "Установлено модов: $installed_count"
}

# Основная функция
main() {
    log_info "🎮 Запуск установщика модов Valheim"
    log_info "=================================================="
    
    # Загружаем конфигурацию
    load_config
    
    # Проверяем, включена ли автоустановка
    if [ "${AUTO_DOWNLOAD:-false}" != "true" ]; then
        log_info "Автоматическая загрузка модов отключена в конфигурации"
        log_info "Для включения установите AUTO_DOWNLOAD=true в mods.conf"
        show_manual_instructions
        return 0
    fi
    
    # Создаем директории
    setup_directories
    
    # Создаем бэкап существующих модов
    if [ "${BACKUP_MODS:-true}" = "true" ] && ls "$MODS_DIR"/*.dll >/dev/null 2>&1; then
        local backup_name="mods_backup_$(date +%Y%m%d_%H%M%S)"
        mkdir -p "$MODS_DIR/backups/$backup_name"
        cp "$MODS_DIR"/*.dll "$MODS_DIR/backups/$backup_name/" 2>/dev/null || true
        log_info "Создан бэкап существующих модов: $backup_name"
    fi
    
    # Устанавливаем моды
    install_configured_mods
    
    # Очищаем временные файлы
    rm -rf "$TEMP_DIR"
    
    log_success "🎉 Установка модов завершена!"
    log_info "📋 Перезапустите сервер командой: docker-compose restart"
}

# Показать инструкции для ручной установки
show_manual_instructions() {
    echo ""
    log_info "📖 Инструкции по ручной установке модов:"
    echo "   1. Отредактируйте mods.conf и включите нужные моды"
    echo "   2. Установите AUTO_DOWNLOAD=true для автоматической загрузки"
    echo "   3. Или скачайте моды вручную:"
    echo "      - Перейдите на https://thunderstore.io/c/valheim/"
    echo "      - Скачайте нужные моды"
    echo "      - Извлеките .dll файлы в папку mods/"
    echo "   4. Перезапустите сервер: docker-compose restart"
}

# Проверка зависимостей
check_dependencies() {
    local missing_deps=()
    
    command -v curl >/dev/null 2>&1 || missing_deps+=("curl")
    command -v unzip >/dev/null 2>&1 || missing_deps+=("unzip")
    
    if [ ${#missing_deps[@]} -ne 0 ]; then
        log_error "Отсутствуют зависимости: ${missing_deps[*]}"
        log_info "Установите недостающие пакеты:"
        log_info "  Ubuntu/Debian: sudo apt install curl unzip"
        log_info "  CentOS/RHEL: sudo yum install curl unzip"
        log_info "  macOS: brew install curl unzip"
        exit 1
    fi
}

# Запуск основной функции
if [ "${BASH_SOURCE[0]}" = "${0}" ]; then
    # Проверяем зависимости
    check_dependencies
    
    # Запускаем основную функцию
    main "$@"
fi