# Решение проблем со Steam API

## Проблема: "ERROR! Failed to install app '896660' (Missing configuration)"

Эта ошибка возникает из-за частых запросов к Steam API, что приводит к временной блокировке.

### Решения:

#### 1. Увеличение интервала обновлений
В файле `.env` установите:
```properties
# Проверка обновлений раз в день вместо каждые 3 часа
UPDATE_INTERVAL=86400

# Отключить обновления при запуске
UPDATE_ON_STARTUP=false
```

#### 2. Использование кэшированной версии сервера
Если у вас уже скачанная версия сервера работает, вы можете:

```bash
# Создать файл блокировки обновлений
echo "LAST_UPDATE_CHECK=$(date +%Y-%m-%d)" > ./data/config/.valheim_server_last_update
echo "FORCE_SKIP_UPDATE=true" >> ./data/config/.valheim_server_last_update
```

#### 3. Ручное обновление
Вместо автоматических обновлений используйте команду:
```bash
# Удалить файл блокировки и перезапустить
rm ./data/config/.valheim_server_last_update
docker compose restart
```

#### 4. Альтернативное решение - отключение обновлений
В docker-compose.yml добавьте:
```yaml
environment:
  VALHEIM_SERVER_AUTO_UPDATE: "false"
```

### Проверка статуса
```bash
# Проверить логи на ошибки Steam
docker compose logs | grep -i steam

# Проверить статус контейнера
docker compose ps
```

### Рекомендации
- Обновляйте сервер вручную, когда это необходимо
- Используйте интервал обновлений не чаще 1-2 раз в день
- Регулярно создавайте бэкапы перед обновлениями