# =============================================================================
# DOCTOR NEOVIM - REPARADOR DE PLUGINS (WINDOWS)
# =============================================================================
# Este script lista tus plugins instalados y te permite borrar los corruptos
# para que Neovim los vuelva a descargar limpios al reiniciar.
# =============================================================================

$ErrorActionPreference = "Stop"
$pluginDir = "$env:LOCALAPPDATA\nvim-data\lazy"

function Show-Header {
    Clear-Host
    Write-Host "🚑 DOCTOR NEOVIM - GESTOR DE REPARACIÓN" -ForegroundColor Cyan
    Write-Host "----------------------------------------"
    Write-Host "Ruta: $pluginDir" -ForegroundColor Gray
    Write-Host "----------------------------------------"
}

# 1. Verificar si existe la carpeta
if (-not (Test-Path $pluginDir)) {
    Show-Header
    Write-Host "❌ No se encontró la carpeta de plugins." -ForegroundColor Red
    Write-Host "   Parece que Neovim nunca ha instalado nada aquí."
    Pause
    exit
}

# Bucle principal del menú
while ($true) {
    Show-Header
    
    # 2. Obtener lista de plugins
    $plugins = Get-ChildItem -Path $pluginDir -Directory
    
    if ($plugins.Count -eq 0) {
        Write-Host "⚠️ La carpeta está vacía. No hay plugins instalados." -ForegroundColor Yellow
        Pause
        exit
    }

    # 3. Mostrar lista numerada
    $i = 1
    foreach ($p in $plugins) {
        # Calculamos tamaño para dar info extra (opcional)
        # $size = "{0:N2} MB" -f ((Get-ChildItem $p.FullName -Recurse | Measure-Object -Property Length -Sum).Sum / 1MB)
        Write-Host "[$i] $($p.Name)" 
        $i++
    }

    Write-Host "----------------------------------------"
    Write-Host "[A] ☢️  BORRAR TODOS (Reinstalación total)" -ForegroundColor Red
    Write-Host "[S] 🚪 SALIR" -ForegroundColor Green
    Write-Host "----------------------------------------"

    # 4. Solicitar acción
    $selection = Read-Host "👉 Escribe el NÚMERO del plugin fallido (o letra)"

    # Lógica de Selección
    if ($selection -match "^[sS]$") {
        break # Salir
    }
    elseif ($selection -match "^[aA]$") {
        $confirm = Read-Host "⚠️ ¿Estás seguro de BORRAR TODO? Se re-descargarán al abrir Neovim (S/N)"
        if ($confirm -match "^[sS]") {
            Write-Host "🔥 Eliminando todo..." -ForegroundColor Red
            Remove-Item -Path "$pluginDir\*" -Recurse -Force
            Write-Host "✅ Carpeta limpia." -ForegroundColor Green
            Write-Host "👉 Abre Neovim para reinstalar todo desde cero."
            Pause
            break
        }
    }
    elseif ($selection -match "^\d+$" -and [int]$selection -le $plugins.Count -and [int]$selection -gt 0) {
        # Borrar un plugin específico
        $target = $plugins[[int]$selection - 1]
        
        Write-Host "`n🗑️  Eliminando: $($target.Name)..." -ForegroundColor Yellow
        try {
            Remove-Item -Path $target.FullName -Recurse -Force
            Write-Host "✅ Eliminado correctamente." -ForegroundColor Green
            Write-Host "💡 PASO SIGUIENTE: Abre Neovim y verás que se instala de nuevo."
            
            Write-Host "`nPresiona una tecla para volver al menú..."
            $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        }
        catch {
            Write-Host "❌ Error al borrar: $_" -ForegroundColor Red
            Write-Host "Asegúrate de que Neovim esté CERRADO."
            Pause
        }
    }
    else {
        Write-Host "❌ Opción no válida." -ForegroundColor Red
        Start-Sleep -Seconds 1
    }
}