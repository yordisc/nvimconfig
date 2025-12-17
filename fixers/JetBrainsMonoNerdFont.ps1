winget install --id DEVCOM.JetBrainsMonoNerdFont

# 1. Definir la URL de la fuente oficial (Versión más reciente)
$url = "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip"
$dest = "$env:TEMP\JetBrainsMonoNF"

# 2. Descargar y Descomprimir (Si tarda es por tu internet, paciencia)
Write-Host "⏳ Descargando JetBrains Mono Nerd Font... Espere por favor." -ForegroundColor Cyan
Invoke-RestMethod -Uri $url -OutFile "$env:TEMP\font.zip"
Expand-Archive -Path "$env:TEMP\font.zip" -DestinationPath $dest -Force

# 3. Abrir la carpeta para instalar
Write-Host "✅ ¡Listo! Se abrirá la carpeta." -ForegroundColor Green
Write-Host "👉 PASO FINAL: Selecciona todos los archivos -> Click Derecho -> Instalar" -ForegroundColor Yellow
Invoke-Item $dest