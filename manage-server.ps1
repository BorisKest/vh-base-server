# Valheim Server Configuration for Docker Compose
# Windows PowerShell version

# Переменные для управления
$ComposeFile = "docker-compose.yml"
$ContainerName = "valheim-server"

# Функции для цветного вывода
function Write-Success { param($Message) Write-Host "✅ $Message" -ForegroundColor Green }
function Write-Warning { param($Message) Write-Host "⚠️  $Message" -ForegroundColor Yellow }
function Write-Error { param($Message) Write-Host "❌ $Message" -ForegroundColor Red }
function Write-Info { param($Message) Write-Host "ℹ️  $Message" -ForegroundColor Cyan }

# Проверка Docker
function Test-Docker {
    try {
        docker --version | Out-Null
        docker compose version | Out-Null
        return $true
    } catch {
        Write-Error "Docker или Docker Compose не установлен"
        return $false
    }
}

# Создание .env файла
function Initialize-Environment {
    if (-not (Test-Path ".env")) {
        if (Test-Path ".env.example") {
            Copy-Item ".env.example" ".env"
            Write-Success "Создан файл .env из шаблона"
            Write-Warning "Отредактируйте .env файл перед запуском сервера"
        } else {
            Write-Error "Файл .env.example не найден"
            return $false
        }
    }
    return $true
}

# Создание необходимых папок
function Initialize-Directories {
    $directories = @(
        "data\config",
        "data\saves", 
        "data\server",
        "data\logs",
        "mods",
        "configs",
        "backups\manual"
    )
    
    foreach ($dir in $directories) {
        if (-not (Test-Path $dir)) {
            New-Item -ItemType Directory -Path $dir -Force | Out-Null
        }
    }
    Write-Success "Директории созданы"
}

# Основные команды

function Start-ValheimServer {
    Write-Info "Запуск сервера Valheim..."
    
    if (-not (Test-Docker)) { return }
    if (-not (Initialize-Environment)) { return }
    
    Initialize-Directories
    
    docker compose up -d
    if ($LASTEXITCODE -eq 0) {
        Write-Success "Сервер запущен успешно!"
        Write-Info "Для просмотра логов: .\manage-server.ps1 -Logs"
    } else {
        Write-Error "Ошибка при запуске сервера"
    }
}

function Stop-ValheimServer {
    Write-Info "Остановка сервера..."
    docker compose down
    Write-Success "Сервер остановлен"
}

function Restart-ValheimServer {
    Write-Info "Перезапуск сервера..."
    docker compose restart
    Write-Success "Сервер перезапущен"
}

function Update-ValheimServer {
    Write-Info "Обновление сервера..."
    docker compose pull
    docker compose up -d
    Write-Success "Сервер обновлен"
}

function Show-ValheimLogs {
    Write-Info "Показ логов сервера (Ctrl+C для выхода)..."
    docker compose logs -f $ContainerName
}

function Show-ValheimStatus {
    Write-Info "Статус контейнеров:"
    docker compose ps
    
    Write-Host ""
    Write-Info "Использование ресурсов:"
    docker stats --no-stream $ContainerName 2>$null
    if ($LASTEXITCODE -ne 0) {
        Write-Warning "Контейнер не запущен"
    }
}

function New-ValheimBackup {
    Write-Info "Создание бэкапа..."
    
    $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
    $backupDir = "backups\manual"
    $backupFile = "$backupDir\valheim_world_$timestamp.tar.gz"
    
    if (Test-Path "data\saves") {
        # Используем docker для создания архива (так как tar может не быть в Windows)
        docker run --rm -v "${PWD}\data:/data" -v "${PWD}\$backupDir:/backup" alpine:latest tar -czf "/backup/valheim_world_$timestamp.tar.gz" -C /data saves/
        
        if ($LASTEXITCODE -eq 0) {
            Write-Success "Бэкап создан: $backupFile"
        } else {
            Write-Error "Ошибка создания бэкапа"
        }
    } else {
        Write-Warning "Папка с сохранениями не найдена"
    }
}

function Enter-ValheimConsole {
    Write-Info "Подключение к консоли сервера..."
    Write-Warning "Для выхода используйте 'exit'"
    docker compose exec $ContainerName bash
}

function Install-ValheimMods {
    Write-Info "Информация об установке модов:"
    
    if (Test-Path "mods\README_MODS.md") {
        Get-Content "mods\README_MODS.md"
    } else {
        Write-Warning "Файл с инструкциями по модам не найден"
        Write-Info "Поместите .dll файлы модов в папку mods\"
        Write-Info "Затем перезапустите сервер: .\manage-server.ps1 -Restart"
    }
}

function Start-ValheimWeb {
    Write-Info "Запуск с веб-интерфейсом..."
    docker compose --profile web up -d
    Write-Success "Веб-интерфейс доступен на http://localhost:8080"
}

function Show-Help {
    Write-Host @"
🎮 Управление сервером Valheim

Использование: .\manage-server.ps1 -[Команда]

Доступные команды:
  -Start     Запустить сервер
  -Stop      Остановить сервер  
  -Restart   Перезапустить сервер
  -Update    Обновить и перезапустить сервер
  -Logs      Показать логи сервера
  -Status    Показать статус сервера
  -Backup    Создать бэкап мира
  -Console   Подключиться к консоли сервера
  -Mods      Информация об установке модов
  -Web       Запустить с веб-интерфейсом
  -Help      Показать эту справку

Примеры:
  .\manage-server.ps1 -Start
  .\manage-server.ps1 -Logs
  .\manage-server.ps1 -Backup

💡 Совет: Отредактируйте .env файл перед первым запуском!
"@ -ForegroundColor White
}

# Параметры скрипта
param(
    [switch]$Start,
    [switch]$Stop,
    [switch]$Restart,
    [switch]$Update,
    [switch]$Logs,
    [switch]$Status,
    [switch]$Backup,
    [switch]$Console,
    [switch]$Mods,
    [switch]$Web,
    [switch]$Help
)

# Выполнение команд
if ($Start) { Start-ValheimServer }
elseif ($Stop) { Stop-ValheimServer }
elseif ($Restart) { Restart-ValheimServer }
elseif ($Update) { Update-ValheimServer }
elseif ($Logs) { Show-ValheimLogs }
elseif ($Status) { Show-ValheimStatus }
elseif ($Backup) { New-ValheimBackup }
elseif ($Console) { Enter-ValheimConsole }
elseif ($Mods) { Install-ValheimMods }
elseif ($Web) { Start-ValheimWeb }
elseif ($Help) { Show-Help }
else { 
    Write-Warning "Не указана команда"
    Show-Help 
}