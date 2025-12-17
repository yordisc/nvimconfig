# =============================================================================
# SCRIPT DE REPARACIÓN AUTOMÁTICA PARA CODEIUM (V2 - CON NAVEGADOR)
# =============================================================================
Write-Host "🔧 INICIANDO REPARACIÓN DE CODEIUM..." -ForegroundColor Cyan
Write-Host "--------------------------------------------------------"

# 1. ABRIR NAVEGADOR Y PEDIR TOKEN
# -----------------------------------------------------------------------------
$authUrl = "https://www.codeium.com/profile?response_type=token&redirect_uri=vim-show-auth-token&state=a&scope=openid%20profile%20email&redirect_parameters_type=query"

Write-Host "🌍 Abriendo navegador para obtener el TOKEN..." -ForegroundColor Yellow
try {
    Start-Process $authUrl
}
catch {
    Write-Host "⚠️ No se pudo abrir el navegador automáticamente. Por favor entra manualmente." -ForegroundColor Red
}

Write-Host "`n👉 PASO 1: Inicia sesión en la web que se acaba de abrir."
Write-Host "👉 PASO 2: Copia el código largo (Token)."
Write-Host "👉 PASO 3: Vuelve aquí, pégalo y presiona Enter." -ForegroundColor Green
Write-Host "--------------------------------------------------------"

$token = Read-Host "Pegar Token aquí"

if ([string]::IsNullOrWhiteSpace($token)) {
    Write-Host "❌ Error: El token no puede estar vacío." -ForegroundColor Red
    Pause
    exit
}

# 2. CONFIGURAR AUTENTICACIÓN (Crear config.json)
# -----------------------------------------------------------------------------
Write-Host "`n💾 Guardando configuración..." -ForegroundColor Yellow
try {
    $authDir = "$env:USERPROFILE\.codeium"
    if (-not (Test-Path $authDir)) {
        New-Item -ItemType Directory -Force -Path $authDir | Out-Null
    }

    # Crear el JSON
    $jsonContent = "{`"apiKey`": `"$token`"}"
    Set-Content -Path "$authDir\config.json" -Value $jsonContent
    Write-Host "✅ Archivo config.json creado exitosamente." -ForegroundColor Green
}
catch {
    Write-Host "❌ Error creando archivo de configuración: $_" -ForegroundColor Red
    Pause
    exit
}

# 3. DESCARGAR EL SERVIDOR DE LENGUAJE (Language Server)
# -----------------------------------------------------------------------------
Write-Host "`n📥 Descargando el motor de Codeium..." -ForegroundColor Yellow
try {
    # Ruta donde Neovim espera encontrar el binario
    $binDir = "$env:LOCALAPPDATA\nvim-data\codeium\bin"
    
    # Limpiamos versión anterior por si está corrupta
    if (Test-Path $binDir) {
        Remove-Item -Path $binDir -Recurse -Force
    }
    New-Item -ItemType Directory -Force -Path $binDir | Out-Null

    # URL directa
    $url = "https://github.com/Exafunction/codeium/releases/latest/download/language_server_windows_x64.exe"
    $outputFile = "$binDir\language_server_windows_x64.exe"

    Write-Host "⏳ Descargando desde GitHub... (Paciencia)" -ForegroundColor Cyan
    
    # Descarga usando .NET para evitar errores de curl/Invoke-WebRequest
    $webClient = New-Object System.Net.WebClient
    $webClient.DownloadFile($url, $outputFile)

    if (Test-Path $outputFile) {
        Write-Host "✅ Servidor descargado en: $outputFile" -ForegroundColor Green
    } else {
        throw "El archivo descargado no aparece en la carpeta."
    }
}
catch {
    Write-Host "❌ Error en la descarga. Verifica tu internet." -ForegroundColor Red
    Write-Host "Detalle: $_" -ForegroundColor Gray
    Pause
    exit
}

# 4. FINALIZAR
# -----------------------------------------------------------------------------
Write-Host "`n--------------------------------------------------------"
Write-Host "🎉 ¡TODO LISTO! Codeium está reparado." -ForegroundColor Green
Write-Host "🚀 Abre Neovim y disfruta."
Write-Host "--------------------------------------------------------"
Pause