# 🔧 Руководство по модам Valheim Server

## Переход на BepInEx

Мы переключились с **ValheimPlus** на **BepInEx** для поддержки современных модов.

### Почему BepInEx?

- ✅ **Больше модов**: поддерживает большинство современных модов
- ✅ **Лучшая совместимость**: более стабильная система
- ✅ **Активное развитие**: регулярные обновления
- ✅ **Модульность**: можно добавлять отдельные моды

## Установленные моды

### 🗂️ Quick Stack Store Sort Trash Restock (v1.4.13)
**Автор**: Goldenrevolver  
**Источник**: [Thunderstore](https://thunderstore.io/c/valheim/p/Goldenrevolver/Quick_Stack_Store_Sort_Trash_Restock/)

**Возможности:**
- 📦 **Quick Stack** - быстро складывать предметы в ближайшие сундуки
- 🔄 **Restock** - пополнять инвентарь из сундуков (еда, стрелы, материалы)
- 📊 **Sort** - сортировка инвентаря и сундуков по категориям
- 🗑️ **Trash** - система утилизации ненужных предметов
- ⭐ **Favorites** - пометка важных предметов/слотов

**Управление (по умолчанию):**
- `Alt + ЛКМ` - пометить предмет как избранный
- `Alt + ПКМ` - пометить слот как избранный
- Кнопки в интерфейсе для Quick Stack, Sort, Store All

## Структура модов

```
data/
├── config/
│   └── bepinex/                    # Конфигурация BepInEx
│       ├── config/                 # Настройки модов (создается автоматически)
│       └── plugins/                # Файлы модов (.dll)
│           ├── QuickStackStore.dll # Основной файл мода
│           ├── Translations/       # Файлы переводов
│           ├── README.md          # Документация мода
│           └── CHANGELOG.md       # История изменений
```

## Установка новых модов

### Способ 1: Автоматическая установка (через Thunderstore)

1. Найдите мод на [Thunderstore](https://thunderstore.io/c/valheim/)
2. Скопируйте ссылку на скачивание
3. Используйте PowerShell для загрузки:

```powershell
# Переход в папку модов
cd "c:\dev\servers\valheim\valheim_base\data\config\bepinex\plugins"

# Загрузка мода (замените URL на актуальный)
Invoke-WebRequest -Uri "URL_МОДА" -OutFile "mod.zip"

# Распаковка
Expand-Archive -Path "mod.zip" -DestinationPath "." -Force

# Удаление архива
Remove-Item "mod.zip"
```

### Способ 2: Ручная установка

1. Скачайте мод с [Thunderstore](https://thunderstore.io/c/valheim/) или [NexusMods](https://www.nexusmods.com/valheim)
2. Найдите файл `.dll` в архиве
3. Скопируйте его в папку `./data/config/bepinex/plugins/`
4. Перезапустите сервер

### Способ 3: Использование менеджера модов

Для удобства можно использовать [Thunderstore Mod Manager](https://www.overwolf.com/app/Thunderstore-Thunderstore_Mod_Manager).

## Конфигурация модов

### Автоматическая конфигурация
BepInEx автоматически создает файлы конфигурации в `./data/config/bepinex/config/` при первом запуске мода.

### Конфигурация через переменные окружения
Можно настраивать моды через `.env` файл:

```bash
# Пример конфигурации BepInEx через переменные
BEPINEXCFG_Logging_DOT_Console_Enabled=true
BEPINEXCFG_Logging_DOT_Console_LogLevel=Info
```

### Редактирование файлов конфигурации
После первого запуска появятся файлы `.cfg` в папке `./data/config/bepinex/config/`, которые можно редактировать напрямую.

## Совместимость модов

### ✅ Совместимые системы
- **Multi User Chest** - для многопользовательского доступа к сундукам
- **Equipment and Quick Slots** - дополнительные слоты экипировки
- **Better Archery** - улучшенная стрельба из лука

### ❌ Несовместимые системы
- **Project AUGA** - конфликт интерфейса (в разработке)
- **ItemDrawers** (некоторые версии)
- **ValheimPlus** - нельзя использовать одновременно с BepInEx

## Управление сервером с модами

### Перезапуск после установки модов
```bash
docker-compose down
docker-compose up -d
```

### Проверка статуса модов
```bash
# Просмотр логов сервера
docker-compose logs -f valheim-server

# Проверка загруженных модов в логах
docker-compose logs valheim-server | grep -i "bepinex\|plugin"
```

### Удаление модов
1. Удалите файл `.dll` из папки `./data/config/bepinex/plugins/`
2. Удалите соответствующие файлы конфигурации из `./data/config/bepinex/config/`
3. Перезапустите сервер

## Рекомендуемые моды

### 🏠 Строительство и декор
- **More Gates** - дополнительные ворота и двери
- **Valheim Furniture** - больше мебели и декораций
- **Building Extension** - расширенные возможности строительства

### ⚔️ Геймплей
- **Equipment and Quick Slots** - дополнительные слоты
- **Skill Injector** - настройка системы навыков
- **Better Combat** - улучшенный бой

### 🗺️ Исследование
- **Minimal Map** - минималистичная карта
- **Unrestricted Portals** - порталы без ограничений
- **Better Networks** - улучшенная синхронизация

### 🛠️ Утилиты и управление инвентарем
- **Quick Stack Store Sort Trash Restock** - комплексное управление инвентарем ⭐ РЕКОМЕНДУЕТСЯ
- **Configuration Manager** - управление настройками модов в игре
- **Server Side Config** - серверные настройки для модов
- **Auto Repair** - автоматический ремонт предметов

## 📦 Установка дополнительных модов

### Пример: Quick Stack Store Sort Trash Restock

Этот популярный мод добавляет удобные функции управления инвентарем:

#### Установка:
1. **Скачайте мод**: https://thunderstore.io/c/valheim/p/Goldenrevolver/Quick_Stack_Store_Sort_Trash_Restock/
2. **Извлеките файлы**: Поместите `QuickStackStore.dll` в `data/config/valheimplus/plugins/QuickStackStore/`
3. **Перезапустите сервер**: `docker compose restart`

#### Возможности:
- **Quick Stack** (ПКМ + Shift): Быстро перемещает предметы в ближайшие контейнеры
- **Store** (ПКМ + Alt): Пополняет существующие стопки в контейнерах  
- **Sort** (ПКМ + Ctrl): Сортирует предметы в контейнере
- **Restock** (ПКМ + Shift + Alt): Пополняет инвентарь из контейнеров
- **Trash** (ПКМ + Delete): Быстро удаляет предметы

### Структура папок для модов:
```
data/config/valheimplus/plugins/
├── QuickStackStore/
│   ├── QuickStackStore.dll         # Основной файл мода
│   ├── Translations/               # Переводы (опционально)
│   └── HOW_TO_INSTALL.md          # Инструкция по установке
├── SomeOtherMod.dll               # Другие моды (.dll прямо в plugins/)
└── configs/                       # Конфигурации модов (если нужны)
```

### Общая процедура установки модов:
1. Скачайте .dll файл мода с Thunderstore или Nexus Mods
2. Поместите его в папку `data/config/valheimplus/plugins/` (или в подпапку)  
3. Перезапустите сервер: `docker compose restart`
4. Проверьте логи на наличие ошибок: `docker compose logs -f`

## Отладка проблем

### Мод не загружается
1. Проверьте, что файл `.dll` находится в правильной папке
2. Убедитесь, что `BEPINEX=true` в `.env` файле
3. Проверьте логи на ошибки: `docker-compose logs valheim-server`

### Конфликты модов
1. Отключите все моды кроме одного
2. Постепенно добавляйте моды обратно
3. Проверьте описания модов на совместимость

### Проблемы с производительностью
1. Уменьшите количество модов
2. Проверьте требования модов к ресурсам
3. Увеличьте лимиты памяти в `docker-compose.yml`

## Обновление модов

### Автоматические обновления
BepInEx НЕ обновляет моды автоматически. Для обновления:

1. Удалите старую версию мода
2. Загрузите новую версию
3. Перезапустите сервер

### Создание бекапа перед обновлением
```bash
# Создание бекапа папки модов
cp -r ./data/config/bepinex ./backup-mods-$(date +%Y%m%d)
```

## Безопасность и производительность

### 🛡️ Рекомендации по безопасности
- Загружайте моды только с проверенных источников
- Регулярно проверяйте обновления модов
- Делайте бекапы перед установкой новых модов

### ⚡ Производительность
- Не устанавливайте слишком много модов одновременно
- Мониторьте использование RAM и CPU
- Используйте только необходимые моды на продакшен сервере

## Источники модов

### 🏪 Официальные источники
- [Thunderstore](https://thunderstore.io/c/valheim/) - основной магазин модов
- [NexusMods](https://www.nexusmods.com/valheim) - альтернативный источник
- [GitHub](https://github.com) - репозитории с открытым кодом

### 📚 Полезные ссылки
- [BepInEx Documentation](https://docs.bepinex.dev/)
- [Valheim Modding Wiki](https://github.com/Valheim-Modding/Wiki/wiki)
- [Discord сообщество](https://discord.gg/RBq2mzeu4z) - Valheim Modding