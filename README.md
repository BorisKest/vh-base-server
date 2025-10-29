# Valheim Docker Server

Это проект для запуска сервера Valheim с поддержкой модов через Docker Compose.

## Особенности для Mac

⚠️ **Важно для пользователей Mac с Apple Silicon (M1/M2)**:
- Сервер запускается в режиме эмуляции x86_64 (`platform: linux/amd64`)
- Это может снизить производительность, но обеспечивает совместимость
- Убедитесь, что Docker Desktop настроен для поддержки многоплатформенных образов

## Быстрый старт

1. **Скопируйте файл конфигурации:**
   ```bash
   cp .env.example .env
   ```

2. **Отредактируйте `.env` файл:**
   - Измените `SERVER_NAME` на желаемое имя сервера (например: `SERVER_NAME=Мой сервер`)
   - Установите `SERVER_PASS` для защиты сервера паролем (например: `SERVER_PASS=МойПароль123`)
   - Настройте другие параметры по необходимости (см. ENV_CONFIGURATION.md)

3. **Проверьте конфигурацию:**
   ```bash
   docker-compose config
   ```

4. **Запустите сервер:**
   ```bash
   docker-compose up -d
   ```

5. **Проверьте статус:**
   ```bash
   docker-compose logs -f
   ```

## Управление сервером

### Основные команды

```bash
# Проверка конфигурации (без запуска)
docker-compose config

# Запуск сервера
docker-compose up -d

# Остановка сервера
docker-compose down

# Перезапуск сервера (применяет изменения из .env)
docker-compose down && docker-compose up -d

# Просмотр логов
docker-compose logs -f valheim-server

# Обновление сервера
docker-compose pull && docker-compose up -d
```

💡 **Важно**: После изменения `.env` файла используйте `docker-compose down && docker-compose up -d` для применения изменений.

### Веб-интерфейс (опционально)

Для запуска с веб-интерфейсом:
```bash
docker-compose --profile web up -d
```

Веб-интерфейс будет доступен по адресу: http://localhost:8080

## Установка модов

### Автоматическая установка популярных модов

Создайте файл `mods/install-popular-mods.sh`:
```bash
#!/bin/bash
# Скрипт автоматически загружает популярные моды
```

### Ручная установка модов

1. Скачайте `.dll` файлы модов с [Nexus Mods](https://www.nexusmods.com/valheim) или [Thunderstore](https://thunderstore.io/c/valheim/)

2. Поместите файлы модов в папку `mods/`:
   ```
   mods/
   ├── SomeAwesomeMod.dll
   ├── AnotherCoolMod.dll
   └── ...
   ```

3. Если мод требует конфигурации, поместите файлы конфигурации в `configs/`

4. Перезапустите сервер:
   ```bash
   docker-compose restart
   ```

### 🌍 Управление мирами

По умолчанию сервер создаст мир с именем `MyWorld` (настраивается в `.env`):

```bash
# Создать новый мир - измените в .env файле:
WORLD_NAME=NewAdventure

# Переключиться на существующий мир:
WORLD_NAME=ExistingWorld
```

**Важно:** После изменения `WORLD_NAME` перезапустите контейнер:
```bash
docker-compose down && docker-compose up -d
```

Все миры сохраняются в `./data/saves/worlds_local/`. Подробности в [WORLD_MANAGEMENT.md](WORLD_MANAGEMENT.md).

### Установленные моды

- **ValheimPlus** - расширенная система модификаций (включает BepInEx)
  - Улучшенное управление инвентарем
  - Крафт из ближайших сундуков
  - Увеличенная вместимость контейнеров
  - Улучшения строительства и геймплея
  - Поддержка дополнительных .dll модов

## Управление модами

ValheimPlus включает интегрированный BepInEx для поддержки дополнительных модов.

**Конфигурация ValheimPlus:** `./data/config/valheimplus/valheim_plus.cfg`

**Установка дополнительных .dll модов:**
1. Скачайте совместимый мод с [Thunderstore](https://thunderstore.io/c/valheim/)
2. Поместите файл `.dll` в `./data/config/valheimplus/plugins/`
3. Перезапустите сервер: `docker-compose restart`

Подробное руководство: **[MODS_GUIDE.md](MODS_GUIDE.md)**

## Порты

Убедитесь, что следующие порты открыты в брандмауэре:

- **2456/udp** - Игровой порт
- **2457/udp** - Порт запросов
- **2458/udp** - Steam порт
- **8080/tcp** - Веб-интерфейс (опционально)

### Настройка брандмауэра на Mac

```bash
# Разрешить входящие подключения (требует sudo)
sudo pfctl -f /etc/pf.conf
```

## Бэкапы

Автоматические бэкапы создаются каждый час и сохраняются в `data/saves/backups/`.

### Ручное создание бэкапа
```bash
docker-compose exec valheim-server backup
```

### Восстановление из бэкапа
1. Остановите сервер: `docker-compose down`
2. Скопируйте нужный бэкап в `data/saves/worlds/`
3. Запустите сервер: `docker-compose up -d`

## Мониторинг

### Просмотр статистики сервера
```bash
# Использование ресурсов
docker stats valheim-server

# Детальная информация
docker-compose exec valheim-server supervisorctl status
```

### Логи
```bash
# Все логи
docker-compose logs -f

# Только игровые логи
docker-compose exec valheim-server tail -f /opt/valheim/logs/valheim_server.log
```

## Решение проблем

### Сервер не запускается
1. Проверьте логи: `docker-compose logs valheim-server`
2. Убедитесь, что порты не заняты: `lsof -i :2456`
3. Проверьте права доступа к папкам: `ls -la data/`

### Низкая производительность на Mac
1. Увеличьте выделенные ресурсы в Docker Desktop
2. Уменьшите ограничения CPU/памяти в `docker-compose.yml`
3. Рассмотрите использование внешнего сервера Linux

### Ошибки Steam API
Если видите `ERROR! Failed to install app '896660' (Missing configuration)`:

1. **Частые обновления блокируются Steam API**
2. Проверьте настройки в `.env`: `UPDATE_INTERVAL=86400` (24 часа)
3. Используйте файл блокировки: создайте `.valheim_server_last_update`
4. **Подробное решение**: [STEAM_API_TROUBLESHOOTING.md](STEAM_API_TROUBLESHOOTING.md)

### Моды не загружаются
1. Проверьте файлы модов в папке `./data/config/valheimplus/plugins/`
2. Убедитесь, что `VALHEIM_PLUS=true` в `.env`
3. Проверьте совместимость версий модов с сервером

### Проблемы с подключением
1. Проверьте настройки брандмауэра
2. Убедитесь, что `SERVER_PUBLIC=false` для локальной игры
3. Используйте прямое подключение по IP

## Производительность

### Рекомендуемые характеристики для Mac

- **RAM**: минимум 8GB, рекомендуется 16GB+
- **CPU**: Intel i5/AMD Ryzen 5 или Apple M1/M2
- **Свободное место**: минимум 5GB для игры + место для модов и бэкапов

### Оптимизация для Apple Silicon

В `docker-compose.yml` можно попробовать:
```yaml
# Вместо platform: linux/amd64 попробуйте:
platform: linux/arm64
# Но это может не работать со всеми модами
```

## 📚 Документация

- **[ENV_CONFIGURATION.md](ENV_CONFIGURATION.md)** - Подробное описание всех переменных окружения
- **[MODS_GUIDE.md](MODS_GUIDE.md)** - Руководство по установке и настройке модов ValheimPlus
- **[WORLD_MANAGEMENT.md](WORLD_MANAGEMENT.md)** - Управление мирами и сохранениями

## Поддержка

- [Документация lloesche/valheim-server](https://github.com/lloesche/valheim-server-docker)
- [BepInEx Documentation](https://docs.bepinex.dev/)
- [Valheim Modding Wiki](https://github.com/Valheim-Modding/Wiki/wiki)
- [Steam Community](https://steamcommunity.com/app/892970)

## Лицензия

Этот проект использует MIT лицензию. Valheim является собственностью Iron Gate AB.