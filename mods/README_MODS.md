# 🎮 Управление модами Valheim Server

Этот гид поможет вам настроить и установить моды для вашего сервера Valheim.

## 📋 Быстрый старт

### 1. Настройка списка модов

Отредактируйте файл `mods/mods.conf` и раскомментируйте (уберите `#`) нужные моды:

```bash
# Раскомментируйте строки для включения модов
EQUIPMENT_AND_QUICK_SLOTS=true     # Дополнительные слоты
CRAFT_FROM_CONTAINERS=true         # Крафт из контейнеров
PLANT_EVERYTHING=true              # Сажайте растения везде
MASS_FARMING=true                  # Массовое фермерство

# Включите автоматическую загрузку
AUTO_DOWNLOAD=true
```

### 2. Установка модов

**Windows PowerShell:**
```powershell
cd mods
.\install-mods.ps1 -Install
```

**Linux/Mac:**
```bash
cd mods
chmod +x install-popular-mods.sh
./install-popular-mods.sh
```

### 3. Перезапуск сервера

```bash
docker-compose restart
```

## 🔧 Доступные моды

### 🎒 Качество жизни

| Мод | Описание | Ключ конфигурации |
|-----|----------|-------------------|
| **Equipment and Quick Slots** | Дополнительные слоты для экипировки | `EQUIPMENT_AND_QUICK_SLOTS` |
| **Craft From Containers** | Крафт предметов из ближайших контейнеров | `CRAFT_FROM_CONTAINERS` |
| **Plant Everything** | Возможность сажать любые растения где угодно | `PLANT_EVERYTHING` |
| **Mass Farming** | Массовая посадка и сбор урожая | `MASS_FARMING` |
| **Auto Repair** | Автоматический ремонт предметов | `AUTO_REPAIR` |

### 🏗️ Строительство

| Мод | Описание | Ключ конфигурации |
|-----|----------|-------------------|
| **Build Share** | Совместное строительство между игроками | `BUILD_SHARE` |
| **Gizmo** | Улучшенный режим строительства | `GIZMO` |
| **More Gates** | Дополнительные типы ворот | `MORE_GATES` |
| **Comfort Tweaks** | Настройки системы комфорта | `COMFORT_TWEAKS` |

### 🗺️ Исследование

| Мод | Описание | Ключ конфигурации |
|-----|----------|-------------------|
| **Cartography Table** | Стол картографа для обмена картами | `CARTOGRAPHY_TABLE` |
| **Epic Loot** | Улучшенная система лута и предметов | `EPIC_LOOT` |
| **Better Continents** | Улучшенная генерация мира | `BETTER_CONTINENTS` |

### ⚔️ Геймплей

| Мод | Описание | Ключ конфигурации |
|-----|----------|-------------------|
| **Spawn That** | Настройка спауна мобов | `SPAWN_THAT` |
| **Creature Level Control** | Контроль уровня существ | `CREATURE_LEVEL_CONTROL` |
| **Valheim Raft** | Улучшенные плоты и корабли | `VALHEIM_RAFT` |

### 🖥️ Интерфейс

| Мод | Описание | Ключ конфигурации |
|-----|----------|-------------------|
| **Clock** | Отображение часов в игре | `CLOCK` |
| **Inventory Tweaks** | Улучшения инвентаря | `INVENTORY_TWEAKS` |
| **Minimal UI** | Минималистичный интерфейс | `MINIMAL_UI` |

## 🛠️ Команды управления

### Windows PowerShell

```powershell
# Установить моды
.\install-mods.ps1 -Install

# Показать установленные моды
.\install-mods.ps1 -List

# Создать бэкап модов
.\install-mods.ps1 -Backup

# Удалить все моды
.\install-mods.ps1 -Clean

# Показать справку
.\install-mods.ps1 -Help
```

### Linux/Mac Bash

```bash
# Установить моды
./install-popular-mods.sh

# Показать установленные моды
ls -la *.dll

# Создать бэкап
tar -czf mods_backup_$(date +%Y%m%d).tar.gz *.dll
```

## 📁 Структура папки модов

```
mods/
├── mods.conf                    # Конфигурация модов
├── install-mods.ps1            # Установщик для Windows
├── install-popular-mods.sh     # Установщик для Linux/Mac
├── install.log                 # Лог установки
├── installed/                  # Информация об установленных модах
│   └── installed_mods.txt
├── backups/                    # Бэкапы модов
│   └── mods_backup_YYYYMMDD/
└── *.dll                      # Файлы модов
```

## ⚙️ Конфигурация модов

### Основные настройки в `mods.conf`:

```bash
# Автоматическая загрузка
AUTO_DOWNLOAD=true

# Проверка обновлений
CHECK_UPDATES=true

# Создание бэкапов
BACKUP_MODS=true

# Максимальный размер файла (МБ)
MAX_DOWNLOAD_SIZE=50

# Таймаут загрузки (сек)
DOWNLOAD_TIMEOUT=60
```

## 🔍 Проверка работы модов

### 1. Проверка в логах сервера:

```bash
# Поиск загруженных плагинов
docker-compose logs valheim-server | grep -i "plugin"

# Поиск ошибок модов
docker-compose logs valheim-server | grep -i "error"
```

### 2. Проверка файлов:

```bash
# Список установленных модов
ls -la mods/*.dll

# Информация о модах
cat mods/installed/installed_mods.txt
```

## 🚨 Решение проблем

### Мод не загружается

1. **Проверьте совместимость версий:**
   ```bash
   docker-compose logs valheim-server | grep -i "version"
   ```

2. **Проверьте зависимости мода:**
   - Некоторые моды требуют других модов
   - Убедитесь, что Valheim Plus включен

3. **Проверьте права на файлы:**
   ```bash
   ls -la mods/*.dll
   chmod 644 mods/*.dll  # Если нужно
   ```

### Сервер не запускается с модами

1. **Временно отключите все моды:**
   ```bash
   # Переместите .dll файлы в backup
   mkdir mods/temp_backup
   mv mods/*.dll mods/temp_backup/
   docker-compose restart
   ```

2. **Добавляйте моды по одному:**
   ```bash
   # Добавляйте по одному и проверяйте
   cp mods/temp_backup/SomeMod.dll mods/
   docker-compose restart
   ```

### Проблемы с загрузкой

1. **Проверьте интернет-соединение**
2. **Увеличьте таймаут в конфигурации:**
   ```bash
   DOWNLOAD_TIMEOUT=120
   ```

3. **Скачайте моды вручную:**
   - Перейдите на [Thunderstore](https://thunderstore.io/c/valheim/)
   - Скачайте нужные моды
   - Извлеките .dll файлы в папку `mods/`

## 🔗 Полезные ссылки

- **[Thunderstore](https://thunderstore.io/c/valheim/)** - основной каталог модов
- **[Valheim Plus](https://github.com/valheimPlus/ValheimPlus)** - главный мод-лоадер
- **[BepInEx](https://github.com/BepInEx/BepInEx)** - платформа для модов
- **[Nexus Mods](https://www.nexusmods.com/valheim)** - альтернативный источник модов

## 💡 Советы

1. **Всегда создавайте бэкапы** перед установкой новых модов
2. **Читайте описания модов** на Thunderstore
3. **Проверяйте совместимость** версий модов с версией игры
4. **Тестируйте моды** на локальном сервере перед продакшеном
5. **Регулярно обновляйте моды** для исправления багов
6. **Используйте только проверенные моды** от надежных авторов

## 🎯 Рекомендуемые наборы модов

### Для новичков:
```bash
EQUIPMENT_AND_QUICK_SLOTS=true
CRAFT_FROM_CONTAINERS=true
CLOCK=true
```

### Для строителей:
```bash
BUILD_SHARE=true
GIZMO=true
PLANT_EVERYTHING=true
MORE_GATES=true
```

### Для исследователей:
```bash
EPIC_LOOT=true
CARTOGRAPHY_TABLE=true
BETTER_CONTINENTS=true
```

### Максимальный набор:
```bash
# Раскомментируйте все нужные моды в mods.conf
# Помните: больше модов = больше нагрузка на сервер
```