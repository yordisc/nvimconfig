# =============================================================================
# INSTALADOR INTELIGENTE DE DEPENDENCIAS NEOVIM (WINDOWS)
# =============================================================================
# Descripción: Instala/Actualiza lenguajes, compiladores y herramientas
# necesarias para el config Fullstack/DevOps de Neovim.
# =============================================================================

# 1. VERIFICAR PERMISOS DE ADMINISTRADOR
if (-NOT ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {  
    Write-Warning "❌ ESTE SCRIPT NECESITA PERMISOS DE ADMINISTRADOR."
    Write-Warning "👉 Por favor, haz Click Derecho en el archivo y selecciona 'Ejecutar con PowerShell' (como Admin)."
    Pause
    Exit
}

$ErrorActionPreference = "Stop"

function Print-Title($text) {
    Write-Host "`n========================================================" -ForegroundColor Cyan
    Write-Host " $text" -ForegroundColor White
    Write-Host "========================================================" -ForegroundColor Cyan
}

function Install-Or-Update ($id, $cmd, $name) {
    Write-Host "🔍 Verificando $name..." -NoNewline
    
    if (Get-Command $cmd -ErrorAction SilentlyContinue) {
        Write-Host " [INSTALADO]" -ForegroundColor Green
        Write-Host "   ♻️  Buscando actualizaciones para $name..." -ForegroundColor Gray
        # Intentamos actualizar, si falla (ej. es la última versión), continuamos sin error
        try {
            winget upgrade --id $id --accept-source-agreements --accept-package-agreements --silent 2>$null
            if ($LASTEXITCODE -eq 0) { Write-Host "   ✅ Actualizado." -ForegroundColor Green }
            else { Write-Host "   ✨ Ya está en la última versión." -ForegroundColor Yellow }
        } catch {
            Write-Host "   ⚠️ No se pudo verificar actualización (¿Quizás se instaló manual?)." -ForegroundColor DarkGray
        }
    }
    else {
        Write-Host " [FALTA]" -ForegroundColor Red
        Write-Host "   ⬇️  Instalando $name..." -ForegroundColor Cyan
        winget install --id $id -e --accept-source-agreements --accept-package-agreements --silent
        Write-Host "   ✅ Instalación completada." -ForegroundColor Green
    }
}

# =============================================================================
# 2. HERRAMIENTAS BASE (Winget)
# =============================================================================
Print-Title "VERIFICANDO HERRAMIENTAS DEL SISTEMA"

# Lista de herramientas: ID de Winget | Comando para chequear | Nombre legible
$tools = @(
    @("Git.Git", "git", "Git"),
    @("Neovim.Neovim", "nvim", "Neovim"),
    @("BurntSushi.ripgrep.MSVC", "rg", "Ripgrep (Buscador rápido)"),
    @("sharkdp.fd", "fd", "Fd (Buscador de archivos)"),
    @("LLVM.LLVM", "clang", "LLVM Clang (Compilador C para Treesitter)"),
    @("JesseDuffield.lazygit", "lazygit", "LazyGit"),
    @("JesseDuffield.lazydocker", "lazydocker", "LazyDocker")
)

foreach ($tool in $tools) {
    Install-Or-Update $tool[0] $tool[1] $tool[2]
}

# =============================================================================
# 3. LENGUAJES DE PROGRAMACIÓN
# =============================================================================
Print-Title "VERIFICANDO LENGUAJES (Runtimes)"

$langs = @(
    @("OpenJS.NodeJS.LTS", "node", "Node.js (LTS)"),
    @("Python.Python.3.12", "python", "Python 3.12"),
    @("GoLang.Go", "go", "Go (Golang)"),
    @("Rustlang.Rustup", "rustup", "Rust (Rustup)"),
    @("Schniz.fnm", "fnm", "Fast Node Manager (Opcional)"),
    @("ShitTools.PHP", "php", "PHP (Solo binarios)") 
    # Nota: Si prefieres XAMPP/Laragon, borra la línea de PHP arriba
)

foreach ($lang in $langs) {
    Install-Or-Update $lang[0] $lang[1] $lang[2]
}

# =============================================================================
# 4. GESTORES DE PAQUETES INTERNOS (PIP & NPM)
# =============================================================================
Print-Title "CONFIGURANDO LIBRERÍAS INTERNAS (Python & Node)"

# A. PYTHON (Pip)
if (Get-Command "pip" -ErrorAction SilentlyContinue) {
    Write-Host "🐍 Instalando soporte para Neovim y Ansible en Python..." -ForegroundColor Cyan
    # pynvim: Necesario para plugins de python en nvim
    # ansible-lint: Necesario para el LSP de Ansible
    pip install --upgrade pynvim ansible-lint
} else {
    Write-Host "❌ Pip no detectado. Reinicia la terminal tras instalar Python." -ForegroundColor Red
}

# B. NODE.JS (Npm)
if (Get-Command "npm" -ErrorAction SilentlyContinue) {
    Write-Host "📦 Instalando soporte para Neovim en Node..." -ForegroundColor Cyan
    # neovim: Soporte remoto
    # tree-sitter-cli: Compilador de gramáticas
    # prettier: Formateador universal
    npm install -g neovim tree-sitter-cli prettier
} else {
    Write-Host "❌ Npm no detectado. Reinicia la terminal tras instalar Node." -ForegroundColor Red
}

# =============================================================================
# 5. FUENTES (JetBrains Mono)
# =============================================================================
Print-Title "VERIFICANDO FUENTE NERD FONT"

$fontPath = "$env:LOCALAPPDATA\Microsoft\Windows\Fonts\JetBrainsMonoNerdFont-Regular.ttf"
# Chequeo rápido si el archivo existe (no es perfecto pero ahorra tiempo)
if (-not (Test-Path $fontPath)) {
    Write-Host "🅰️  La fuente no parece estar instalada. Descargando..." -ForegroundColor Yellow
    
    # Script embebido de instalación de fuentes
    $url = "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip"
    $dest = "$env:TEMP\JetBrainsMonoNF"
    Invoke-RestMethod -Uri $url -OutFile "$env:TEMP\font.zip"
    Expand-Archive -Path "$env:TEMP\font.zip" -DestinationPath $dest -Force
    
    Write-Host "⚠️  Se abrirá la carpeta de fuentes." -ForegroundColor Yellow
    Write-Host "👉  Por favor selecciona los archivos y dale 'Instalar' manualmente."
    Invoke-Item $dest
} else {
    Write-Host "✅ JetBrains Mono Nerd Font parece estar instalada." -ForegroundColor Green
}

Print-Title "🎉 INSTALACIÓN FINALIZADA"
Write-Host "Recuerda:"
Write-Host "1. Cierra esta terminal y abre una nueva para recargar las rutas (PATH)."
Write-Host "2. Abre Neovim y ejecuta :Mason para terminar de configurar servidores."
Write-Host "3. Si PHP o Go no funcionan, reinicia la PC."
Pause