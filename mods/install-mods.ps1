param(# PowerShell скрипт для управления модами Valheim# PowerShell скрипт для установки модов Valheim

    [switch]$Install,

    [switch]$List,# Исправленная версия без синтаксических ошибок# Упрощенная и исправленная версия

    [switch]$Backup,

    [switch]$Clean,

    [switch]$Help

)param(param(



$ModsDir = Split-Path -Parent $MyInvocation.MyCommand.Path    [switch]$Install,    [switch]$Install,

$ConfigFile = Join-Path $ModsDir "mods.conf"

    [switch]$List,    [switch]$List,

function Show-InstalledMods {

    Write-Host "📦 Установленные моды:" -ForegroundColor Cyan    [switch]$Backup,    [switch]$Backup,

    

    $dllFiles = Get-ChildItem -Path $ModsDir -Filter "*.dll" -ErrorAction SilentlyContinue    [switch]$Clean,    [switch]$Clean,

    if ($dllFiles -and $dllFiles.Count -gt 0) {

        foreach ($dll in $dllFiles) {    [switch]$Help    [switch]$Help

            $size = [math]::Round($dll.Length / 1KB, 2)

            $modified = $dll.LastWriteTime.ToString("yyyy-MM-dd HH:mm")))

            Write-Host "  ✅ $($dll.Name) ($size KB, изменен: $modified)" -ForegroundColor Green

        }

        Write-Host "✅ Найдено модов: $($dllFiles.Count)" -ForegroundColor Green

    } else {# Пути и переменные# Пути и переменные

        Write-Host "⚠️  Моды не установлены" -ForegroundColor Yellow

    }$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

    

    Write-Host ""$ModsDir = $ScriptDir$ModsDir = $ScriptDir

    Write-Host "📋 Конфигурация модов:" -ForegroundColor Cyan

    if (Test-Path $ConfigFile) {$ConfigFile = Join-Path $ModsDir "mods.conf"$ConfigFile = Join-Path $ModsDir "mods.conf"

        $enabledMods = @()

        Get-Content $ConfigFile | ForEach-Object {

            if ($_ -match '^([^#][^=]+)=true') {

                $modName = $matches[1].Trim()# Функции для цветного вывода# Функции для цветного вывода

                $enabledMods += $modName

            }function Write-Success {function Write-Success($Message) { Write-Host "✅ $Message" -ForegroundColor Green }

        }

            param($Message)function Write-Warning($Message) { Write-Host "⚠️  $Message" -ForegroundColor Yellow }

        if ($enabledMods.Count -gt 0) {

            foreach ($mod in $enabledMods) {    Write-Host "✅ $Message" -ForegroundColor Greenfunction Write-Error($Message) { Write-Host "❌ $Message" -ForegroundColor Red }

                Write-Host "  🟢 $mod" -ForegroundColor Green

            }}function Write-Info($Message) { Write-Host "ℹ️  $Message" -ForegroundColor Cyan }

        } else {

            Write-Host "⚠️  Нет включенных модов в конфигурации" -ForegroundColor Yellow

        }

    } else {function Write-Warning {# Список установленных модов

        Write-Host "⚠️  Файл конфигурации не найден" -ForegroundColor Yellow

    }    param($Message)function Show-InstalledMods {

}

    Write-Host "⚠️  $Message" -ForegroundColor Yellow    Write-Info "📦 Установленные моды:"

function New-ModsBackup {

    $backupName = "mods_backup_$(Get-Date -Format 'yyyyMMdd_HHmmss')"}    

    $backupDir = Join-Path $ModsDir "backups\$backupName"

        $dllFiles = Get-ChildItem -Path $ModsDir -Filter "*.dll" -ErrorAction SilentlyContinue

    if (-not (Test-Path (Join-Path $ModsDir "backups"))) {

        New-Item -ItemType Directory -Path (Join-Path $ModsDir "backups") -Force | Out-Nullfunction Write-Error {    if ($dllFiles -and $dllFiles.Count -gt 0) {

    }

        param($Message)        foreach ($dll in $dllFiles) {

    New-Item -ItemType Directory -Path $backupDir -Force | Out-Null

        Write-Host "❌ $Message" -ForegroundColor Red            $size = [math]::Round($dll.Length / 1KB, 2)

    $dllFiles = Get-ChildItem -Path $ModsDir -Filter "*.dll" -ErrorAction SilentlyContinue

    if ($dllFiles -and $dllFiles.Count -gt 0) {}            $modified = $dll.LastWriteTime.ToString("yyyy-MM-dd HH:mm")

        foreach ($dll in $dllFiles) {

            Copy-Item $dll.FullName $backupDir -Force            Write-Host "  ✅ $($dll.Name) ($size KB, изменен: $modified)" -ForegroundColor Green

        }

        Write-Host "✅ Создан бэкап модов: $backupName" -ForegroundColor Greenfunction Write-Info {        }

        Write-Host "ℹ️  Бэкап сохранен в: $backupDir" -ForegroundColor Cyan

    } else {    param($Message)        Write-Success "Найдено модов: $($dllFiles.Count)"

        Write-Host "⚠️  Нет модов для бэкапа" -ForegroundColor Yellow

    }    Write-Host "ℹ️  $Message" -ForegroundColor Cyan    } else {

}

}        Write-Warning "Моды не установлены"

function Clear-Mods {

    Write-Host "⚠️  ВНИМАНИЕ: Это удалит ВСЕ установленные моды!" -ForegroundColor Yellow    }

    $confirmation = Read-Host "Введите 'YES' для подтверждения"

    # Список установленных модов    

    if ($confirmation -eq "YES") {

        $dllFiles = Get-ChildItem -Path $ModsDir -Filter "*.dll" -ErrorAction SilentlyContinuefunction Show-InstalledMods {    # Показываем конфигурацию

        if ($dllFiles -and $dllFiles.Count -gt 0) {

            foreach ($dll in $dllFiles) {    Write-Info "📦 Установленные моды:"    Write-Host ""

                Remove-Item $dll.FullName -Force

                Write-Host "ℹ️  Удален: $($dll.Name)" -ForegroundColor Cyan        Write-Info "📋 Конфигурация модов:"

            }

            Write-Host "✅ Все моды удалены" -ForegroundColor Green    $dllFiles = Get-ChildItem -Path $ModsDir -Filter "*.dll" -ErrorAction SilentlyContinue    if (Test-Path $ConfigFile) {

        } else {

            Write-Host "⚠️  Нет модов для удаления" -ForegroundColor Yellow    if ($dllFiles -and $dllFiles.Count -gt 0) {        $enabledMods = @()

        }

    } else {        foreach ($dll in $dllFiles) {        Get-Content $ConfigFile | ForEach-Object {

        Write-Host "ℹ️  Операция отменена" -ForegroundColor Cyan

    }            $size = [math]::Round($dll.Length / 1KB, 2)            if ($_ -match '^([^#][^=]+)=true') {

}

            $modified = $dll.LastWriteTime.ToString("yyyy-MM-dd HH:mm")                $modName = $matches[1].Trim()

function Install-Mods {

    Write-Host "🎮 Установка модов..." -ForegroundColor Cyan            Write-Host "  ✅ $($dll.Name) ($size KB, изменен: $modified)" -ForegroundColor Green                $enabledMods += $modName

    

    if (-not (Test-Path $ConfigFile)) {        }            }

        Write-Host "❌ Файл конфигурации mods.conf не найден" -ForegroundColor Red

        return        Write-Success "Найдено модов: $($dllFiles.Count)"        }

    }

        } else {        

    $autoDownload = $false

    Get-Content $ConfigFile | ForEach-Object {        Write-Warning "Моды не установлены"        if ($enabledMods.Count -gt 0) {

        if ($_ -match '^AUTO_DOWNLOAD=true') {

            $autoDownload = $true    }            foreach ($mod in $enabledMods) {

        }

    }                    Write-Host "  🟢 $mod" -ForegroundColor Green

    

    if (-not $autoDownload) {    # Показываем конфигурацию            }

        Write-Host "⚠️  Автоматическая загрузка отключена в конфигурации" -ForegroundColor Yellow

        Write-Host "ℹ️  Для включения установите AUTO_DOWNLOAD=true в mods.conf" -ForegroundColor Cyan    Write-Host ""        } else {

        Write-Host ""

        Write-Host "📖 Инструкции по ручной установке:" -ForegroundColor Cyan    Write-Info "📋 Конфигурация модов:"            Write-Warning "Нет включенных модов в конфигурации"

        Write-Host "1. Перейдите на https://thunderstore.io/c/valheim/" -ForegroundColor White

        Write-Host "2. Скачайте нужные моды" -ForegroundColor White    if (Test-Path $ConfigFile) {        }

        Write-Host "3. Извлеките .dll файлы в эту папку: $ModsDir" -ForegroundColor White

        Write-Host "4. Перезапустите сервер: docker-compose restart" -ForegroundColor White        $enabledMods = @()    } else {

        return

    }        Get-Content $ConfigFile | ForEach-Object {        Write-Warning "Файл конфигурации не найден"

    

    Write-Host "ℹ️  Автоматическая установка модов пока не реализована" -ForegroundColor Cyan            if ($_ -match '^([^#][^=]+)=true') {    }

    Write-Host "ℹ️  Используйте ручную установку модов" -ForegroundColor Cyan

}                $modName = $matches[1].Trim()}



function Show-Help {                $enabledMods += $modName

    Write-Host @"

🎮 Установщик модов Valheim для Windows            }# Создание бэкапа



Использование: .\install-mods.ps1 -[Команда]        }function New-ModsBackup {



Команды:            $backupName = "mods_backup_$(Get-Date -Format 'yyyyMMdd_HHmmss')"

  -Install   Показать инструкции по установке модов

  -List      Показать список установленных модов        if ($enabledMods.Count -gt 0) {    $backupDir = Join-Path $ModsDir "backups\$backupName"

  -Backup    Создать бэкап текущих модов

  -Clean     Удалить все установленные моды            foreach ($mod in $enabledMods) {    

  -Help      Показать эту справку

                Write-Host "  🟢 $mod" -ForegroundColor Green    if (-not (Test-Path (Join-Path $ModsDir "backups"))) {

Примеры:

  .\install-mods.ps1 -List            }        New-Item -ItemType Directory -Path (Join-Path $ModsDir "backups") -Force | Out-Null

  .\install-mods.ps1 -Backup

        } else {    }

📝 Настройка:

  Отредактируйте файл mods.conf для выбора модов            Write-Warning "Нет включенных модов в конфигурации"    



🔗 Полезные ссылки:        }    New-Item -ItemType Directory -Path $backupDir -Force | Out-Null

  Thunderstore: https://thunderstore.io/c/valheim/

  Valheim Plus: https://github.com/valheimPlus/ValheimPlus    } else {    



💡 Ручная установка модов:        Write-Warning "Файл конфигурации не найден"    $dllFiles = Get-ChildItem -Path $ModsDir -Filter "*.dll" -ErrorAction SilentlyContinue

  1. Скачайте мод с Thunderstore

  2. Извлеките .dll файлы в папку mods/    }    if ($dllFiles -and $dllFiles.Count -gt 0) {

  3. Перезапустите сервер: docker-compose restart

"@ -ForegroundColor White}        foreach ($dll in $dllFiles) {

}

            Copy-Item $dll.FullName $backupDir -Force

Write-Host "🎮 Управление модами Valheim (Windows PowerShell)" -ForegroundColor Cyan

Write-Host "==================================================" -ForegroundColor Cyan# Создание бэкапа        }



if ($Install) {function New-ModsBackup {        Write-Success "Создан бэкап модов: $backupName"

    Install-Mods

} elseif ($List) {    $backupName = "mods_backup_$(Get-Date -Format 'yyyyMMdd_HHmmss')"        Write-Info "Бэкап сохранен в: $backupDir"

    Show-InstalledMods

} elseif ($Backup) {    $backupDir = Join-Path $ModsDir "backups\$backupName"    } else {

    New-ModsBackup

} elseif ($Clean) {            Write-Warning "Нет модов для бэкапа"

    Clear-Mods

} elseif ($Help) {    if (-not (Test-Path (Join-Path $ModsDir "backups"))) {    }

    Show-Help

} else {        New-Item -ItemType Directory -Path (Join-Path $ModsDir "backups") -Force | Out-Null}

    Write-Host "⚠️  Не указана команда" -ForegroundColor Yellow

    Write-Host "ℹ️  Используйте -Help для справки" -ForegroundColor Cyan    }

    Write-Host ""

    Show-Help    # Очистка модов

}
    New-Item -ItemType Directory -Path $backupDir -Force | Out-Nullfunction Clear-Mods {

        Write-Warning "⚠️  ВНИМАНИЕ: Это удалит ВСЕ установленные моды!"

    $dllFiles = Get-ChildItem -Path $ModsDir -Filter "*.dll" -ErrorAction SilentlyContinue    $confirmation = Read-Host "Введите 'YES' для подтверждения"

    if ($dllFiles -and $dllFiles.Count -gt 0) {    

        foreach ($dll in $dllFiles) {    if ($confirmation -eq "YES") {

            Copy-Item $dll.FullName $backupDir -Force        $dllFiles = Get-ChildItem -Path $ModsDir -Filter "*.dll" -ErrorAction SilentlyContinue

        }        if ($dllFiles -and $dllFiles.Count -gt 0) {

        Write-Success "Создан бэкап модов: $backupName"            foreach ($dll in $dllFiles) {

        Write-Info "Бэкап сохранен в: $backupDir"                Remove-Item $dll.FullName -Force

    } else {                Write-Info "Удален: $($dll.Name)"

        Write-Warning "Нет модов для бэкапа"            }

    }            Write-Success "Все моды удалены"

}        } else {

            Write-Warning "Нет модов для удаления"

# Очистка модов        }

function Clear-Mods {    } else {

    Write-Warning "⚠️  ВНИМАНИЕ: Это удалит ВСЕ установленные моды!"        Write-Info "Операция отменена"

    $confirmation = Read-Host "Введите 'YES' для подтверждения"    }

    }

    if ($confirmation -eq "YES") {

        $dllFiles = Get-ChildItem -Path $ModsDir -Filter "*.dll" -ErrorAction SilentlyContinue# Установка модов (упрощенная версия)

        if ($dllFiles -and $dllFiles.Count -gt 0) {function Install-Mods {

            foreach ($dll in $dllFiles) {    Write-Info "🎮 Установка модов..."

                Remove-Item $dll.FullName -Force    

                Write-Info "Удален: $($dll.Name)"    # Проверяем конфигурацию

            }    if (-not (Test-Path $ConfigFile)) {

            Write-Success "Все моды удалены"        Write-Error "Файл конфигурации mods.conf не найден"

        } else {        return

            Write-Warning "Нет модов для удаления"    }

        }    

    } else {    # Читаем конфигурацию

        Write-Info "Операция отменена"    $autoDownload = $false

    }    Get-Content $ConfigFile | ForEach-Object {

}        if ($_ -match '^AUTO_DOWNLOAD=true') {

            $autoDownload = $true

# Установка модов (упрощенная версия)        }

function Install-Mods {    }

    Write-Info "🎮 Установка модов..."    

        if (-not $autoDownload) {

    # Проверяем конфигурацию        Write-Warning "Автоматическая загрузка отключена в конфигурации"

    if (-not (Test-Path $ConfigFile)) {        Write-Info "Для включения установите AUTO_DOWNLOAD=true в mods.conf"

        Write-Error "Файл конфигурации mods.conf не найден"        Write-Info ""

        return        Write-Info "📖 Инструкции по ручной установке:"

    }        Write-Info "1. Перейдите на https://thunderstore.io/c/valheim/"

            Write-Info "2. Скачайте нужные моды"

    # Читаем конфигурацию        Write-Info "3. Извлеките .dll файлы в эту папку: $ModsDir"

    $autoDownload = $false        Write-Info "4. Перезапустите сервер: docker-compose restart"

    Get-Content $ConfigFile | ForEach-Object {        return

        if ($_ -match '^AUTO_DOWNLOAD=true') {    }

            $autoDownload = $true    

        }    Write-Info "Автоматическая установка модов пока не реализована"

    }    Write-Info "Используйте ручную установку модов"

    }

    if (-not $autoDownload) {

        Write-Warning "Автоматическая загрузка отключена в конфигурации"# Показать помощь

        Write-Info "Для включения установите AUTO_DOWNLOAD=true в mods.conf"function Show-Help {

        Write-Info ""    Write-Host @"

        Write-Info "📖 Инструкции по ручной установке:"🎮 Установщик модов Valheim для Windows

        Write-Info "1. Перейдите на https://thunderstore.io/c/valheim/"

        Write-Info "2. Скачайте нужные моды"Использование: .\install-mods.ps1 -[Команда]

        Write-Info "3. Извлеките .dll файлы в эту папку: $ModsDir"

        Write-Info "4. Перезапустите сервер: docker-compose restart"Команды:

        return  -Install   Показать инструкции по установке модов

    }  -List      Показать список установленных модов

      -Backup    Создать бэкап текущих модов

    Write-Info "Автоматическая установка модов пока не реализована"  -Clean     Удалить все установленные моды

    Write-Info "Используйте ручную установку модов"  -Help      Показать эту справку

}

Примеры:

# Показать помощь  .\install-mods.ps1 -List

function Show-Help {  .\install-mods.ps1 -Backup

    Write-Host @"

🎮 Установщик модов Valheim для Windows📝 Настройка:

  Отредактируйте файл mods.conf для выбора модов

Использование: .\install-mods.ps1 -[Команда]

🔗 Полезные ссылки:

Команды:  Thunderstore: https://thunderstore.io/c/valheim/

  -Install   Показать инструкции по установке модов  Valheim Plus: https://github.com/valheimPlus/ValheimPlus

  -List      Показать список установленных модов

  -Backup    Создать бэкап текущих модов💡 Ручная установка модов:

  -Clean     Удалить все установленные моды  1. Скачайте мод с Thunderstore

  -Help      Показать эту справку  2. Извлеките .dll файлы в папку mods/

  3. Перезапустите сервер: docker-compose restart

Примеры:"@ -ForegroundColor White

  .\install-mods.ps1 -List}

  .\install-mods.ps1 -Backup

# Основная логика

📝 Настройка:Write-Info "🎮 Установщик модов Valheim (Windows PowerShell)"

  Отредактируйте файл mods.conf для выбора модовWrite-Info "=================================================="



🔗 Полезные ссылки:if ($Install) {

  Thunderstore: https://thunderstore.io/c/valheim/    Install-Mods

  Valheim Plus: https://github.com/valheimPlus/ValheimPlus} elseif ($List) {

    Show-InstalledMods

💡 Ручная установка модов:} elseif ($Backup) {

  1. Скачайте мод с Thunderstore    New-ModsBackup

  2. Извлеките .dll файлы в папку mods/} elseif ($Clean) {

  3. Перезапустите сервер: docker-compose restart    Clear-Mods

"@ -ForegroundColor White} elseif ($Help) {

}    Show-Help

} else {

# Основная логика    Write-Warning "Не указана команда"

Write-Info "🎮 Управление модами Valheim (Windows PowerShell)"    Write-Info "Используйте -Help для справки"

Write-Info "=================================================="    Write-Info ""

    Show-Help

if ($Install) {}
    Install-Mods
} elseif ($List) {
    Show-InstalledMods
} elseif ($Backup) {
    New-ModsBackup
} elseif ($Clean) {
    Clear-Mods
} elseif ($Help) {
    Show-Help
} else {
    Write-Warning "Не указана команда"
    Write-Info "Используйте -Help для справки"
    Write-Info ""
    Show-Help
}