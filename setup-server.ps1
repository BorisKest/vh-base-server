param(
    [string]$ServerName = "",
    [string]$WorldName = "",
    [string]$Password = "",
    [switch]$Public,
    [switch]$Help
)

function Show-Help {
    Write-Host "Setup Valheim Server" -ForegroundColor Cyan
    Write-Host "Usage: .\setup-server.ps1 [options]" -ForegroundColor White
    Write-Host ""
    Write-Host "Options:" -ForegroundColor Yellow
    Write-Host "  -ServerName 'Name'     Server name" -ForegroundColor White
    Write-Host "  -WorldName 'World'     World name" -ForegroundColor White
    Write-Host "  -Password 'Pass'       Server password" -ForegroundColor White
    Write-Host "  -Public                Make server public" -ForegroundColor White
    Write-Host "  -Help                  Show this help" -ForegroundColor White
    Write-Host ""
    Write-Host "Examples:" -ForegroundColor Yellow
    Write-Host "  .\setup-server.ps1 -ServerName 'My Server' -Password '123456'" -ForegroundColor Gray
    Write-Host "  .\setup-server.ps1 -ServerName 'Open Server' -Public" -ForegroundColor Gray
}

if ($Help) {
    Show-Help
    exit
}

Write-Host "Valheim Server Setup" -ForegroundColor Cyan
Write-Host "===================" -ForegroundColor Cyan

if (-not (Test-Path ".env")) {
    if (Test-Path ".env.example") {
        Copy-Item ".env.example" ".env"
        Write-Host "Created .env file from template" -ForegroundColor Green
    } else {
        Write-Host "ERROR: .env.example not found!" -ForegroundColor Red
        exit 1
    }
}

if ([string]::IsNullOrEmpty($ServerName)) {
    $ServerName = Read-Host "Enter server name (or press Enter for 'My Valheim Server')"
    if ([string]::IsNullOrEmpty($ServerName)) {
        $ServerName = "My Valheim Server"
    }
}

if ([string]::IsNullOrEmpty($WorldName)) {
    $WorldName = Read-Host "Enter world name (or press Enter for 'MyWorld')"
    if ([string]::IsNullOrEmpty($WorldName)) {
        $WorldName = "MyWorld"
    }
}

if ([string]::IsNullOrEmpty($Password) -and -not $Public) {
    $Password = Read-Host "Enter server password (or press Enter for open server)"
}

if (-not $Public) {
    $publicChoice = Read-Host "Make server public? (y/N)"
    $Public = $publicChoice -eq "y" -or $publicChoice -eq "Y"
}

Write-Host ""
Write-Host "Updating settings..." -ForegroundColor Cyan

$envContent = Get-Content ".env"
$newEnvContent = @()

foreach ($line in $envContent) {
    if ($line -match '^SERVER_NAME=') {
        $newEnvContent += "SERVER_NAME=$ServerName"
    } elseif ($line -match '^WORLD_NAME=') {
        $newEnvContent += "WORLD_NAME=$WorldName"
    } elseif ($line -match '^SERVER_PASS=') {
        $newEnvContent += "SERVER_PASS=$Password"
    } elseif ($line -match '^SERVER_PUBLIC=') {
        $newEnvContent += "SERVER_PUBLIC=$($Public.ToString().ToLower())"
    } else {
        $newEnvContent += $line
    }
}

Set-Content ".env" $newEnvContent -Encoding UTF8

Write-Host ""
Write-Host "Settings saved:" -ForegroundColor Green
Write-Host "  Server Name: $ServerName" -ForegroundColor White
Write-Host "  World Name: $WorldName" -ForegroundColor White
$passwordDisplay = if ([string]::IsNullOrEmpty($Password)) { "None (open server)" } else { "***" }
Write-Host "  Password: $passwordDisplay" -ForegroundColor White
$publicDisplay = if ($Public) { "Yes" } else { "No" }
Write-Host "  Public: $publicDisplay" -ForegroundColor White

Write-Host ""
Write-Host "To start the server run:" -ForegroundColor Cyan
Write-Host "   docker-compose up -d" -ForegroundColor Yellow

Write-Host ""
Write-Host "To check configuration:" -ForegroundColor Cyan
Write-Host "   docker-compose config" -ForegroundColor Yellow