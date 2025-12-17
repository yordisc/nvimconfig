-- ==========================================================================
-- options.lua - Configuración Base y Comportamiento
-- ==========================================================================
local opt = vim.opt

-- 1. APARIENCIA VISUAL
opt.termguicolors = true      -- [cite: 30] Activa colores reales (vital para Monokai)
opt.number = true             -- [cite: 22] Muestra números de línea
opt.relativenumber = true     -- [cite: 22] Números relativos para saltos rápidos
opt.numberwidth = 2           -- [cite: 22] Ancho de la columna de números
opt.cursorline = true         -- [cite: 23] Resalta la línea donde está el cursor
opt.signcolumn = "yes"        -- Muestra siempre la columna de signos (evita saltos visuales)
opt.scrolloff = 8             -- [cite: 22] Mantiene 8 líneas de margen al hacer scroll
opt.sidescrolloff = 8         -- Mismo margen pero lateral
opt.fillchars = { eob = " " } -- Elimina las virgulillas (~) al final del archivo para limpieza
opt.showmode = false          -- No mostrar "-- INSERT --" (la barra de estado lo hará)

-- 2. COMPORTAMIENTO DE EDICIÓN
opt.wrap = false              -- [cite: 26] No partir líneas largas automáticamente (mejor para código)
opt.linebreak = true          -- Si se parten, que sea en palabras completas
opt.mouse = "a"               -- [cite: 22] Habilitar mouse en todos los modos
opt.iskeyword:append("-")     -- Considera 'mi-variable' como una sola palabra

-- 3. INDENTACIÓN (Híbrida para tus lenguajes)
-- Configurado a 4 espacios por defecto (PHP/Laravel/Java), pero inteligente.
opt.tabstop = 4               -- [cite: 25] Ancho visual del tab
opt.softtabstop = 4           -- [cite: 26] Espacios al borrar indentación
opt.shiftwidth = 4            -- [cite: 26] Espacios para autoindentación
opt.expandtab = true          -- [cite: 25] Convierte tabs en espacios (Estándar moderno)
opt.smartindent = true        -- Indentación inteligente para código nuevo

-- 4. BÚSQUEDA
opt.ignorecase = true         -- [cite: 30] Ignorar mayúsculas al buscar...
opt.smartcase = true          --[cite: 30]...a menos que escribas una Mayúscula
opt.hlsearch = true           -- [cite: 30] Resalta todas las coincidencias
opt.incsearch = true          -- [cite: 30] Muestra coincidencias mientras escribes

-- 5. MEMORIA Y RENDIMIENTO (Optimizado para 4GB RAM)
opt.hidden = true             -- [cite: 23] Permite cambiar de buffer sin guardar obligatoriamente
opt.history = 1000            -- [cite: 23] Historial de comandos
opt.lazyredraw = false        -- [cite: 23] Desactivado para evitar glitches con plugins modernos de UI
opt.updatetime = 200          -- Actualización rápida (vital para plugins de Git y Auto-save)
opt.timeoutlen = 300          -- Espera máxima para atajos (hace la interfaz ágil)

-- 6. ARCHIVOS DE RESPALDO Y SWAP
-- Desactivados para ahorrar I/O y espacio, confiamos en el Undo permanente.
opt.backup = false            -- [cite: 23] Sin archivos ~backup
opt.writebackup = false       -- [cite: 23] Sin escritura de backup
opt.swapfile = false          -- [cite: 23] Sin archivos .swp (Ahorra recursos)

-- 7. DESHACER INFINITO Y PORTABLE (Tu petición específica)
opt.undofile = true           -- [cite: 23] Activa deshacer persistente en disco
opt.undolevels = 10000        -- [cite: 23] Aumentado a 10,000 cambios
opt.undoreload = 10000        -- Guarda buffer al recargar
-- Ruta inteligente que funciona en Linux y Windows automáticamente:
opt.undodir = vim.fn.stdpath("state") .. "/undo"

-- 8. PORTAPAPELES
opt.clipboard = "unnamedplus" -- [cite: 23] Sincroniza con el portapapeles del sistema (Ctrl+C/V funcionan)

-- 9. VENTANAS DIVIDIDAS (Splits)
opt.splitbelow = true         -- [cite: 26] Abrir horizontalmente abajo
opt.splitright = true         -- [cite: 26] Abrir verticalmente a la derecha

-- =============================================================================
-- 10. CONFIGURACIÓN DE TERMINAL (CORREGIDA)
-- =============================================================================

if vim.fn.has("win32") == 1 then
  -- Lista de posibles ubicaciones de Git Bash
  local git_bash_paths = {
    "C:/Program Files/Git/bin/bash.exe",
    "C:/Program Files (x86)/Git/bin/bash.exe",
    vim.fn.expand("$LOCALAPPDATA/Programs/Git/bin/bash.exe"),
    vim.fn.expand("$USERPROFILE/scoop/apps/git/current/bin/bash.exe"),
  }

  local bash_found = false

  for _, path in ipairs(git_bash_paths) do
    if vim.fn.filereadable(path) == 1 then
      -- ¡Encontrado! Configuramos Neovim para usar Bash
      vim.opt.shell = path
      vim.opt.shellcmdflag = "-c"
      vim.opt.shellquote = ""
      vim.opt.shellxquote = ""
      
      -- IMPORTANTE: Para Git Bash esto DEBE ser true (usar /)
      vim.opt.shellslash = false
      
      bash_found = true
      break
    end
  end

  -- Si no encuentra Git Bash, usamos PowerShell
  if not bash_found then
    vim.opt.shell = "powershell.exe"
    vim.opt.shellcmdflag = "-NoLogo -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.Encoding]::UTF8;"
    vim.opt.shellredir = "2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode"
    vim.opt.shellpipe = "2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode"
    vim.opt.shellquote = ""
    vim.opt.shellxquote = ""
    
    -- IMPORTANTE: Para PowerShell esto DEBE ser false (usar \)
    vim.opt.shellslash = false 
  end
end

-- =============================================================================
-- 11. CONFIGURACIÓN DE NEOVIDE (GUI)
-- =============================================================================
if vim.g.neovide then
  -- 1. FUENTE Y TAMAÑO
  -- Ajusta 'h10' si la ves muy grande o muy pequeña
  vim.o.guifont = "JetBrainsMono NF:h10"

  -- 2. EFECTOS VISUALES (Ajustados para rendimiento)
  vim.g.neovide_transparency = 0.95      -- Un poco de transparencia (0.0 a 1.0)
  vim.g.neovide_cursor_vfx_mode = "railgun" -- Efecto de partículas: railgun, torpedo, pixiedust...
  
  -- 3. RENDIMIENTO (Para tu laptop de 4GB RAM)
  -- Si notas que va lento, baja el refresco a 60
  vim.g.neovide_refresh_rate = 60
  vim.g.neovide_confirm_quit = true
  
  -- 4. COPIAR/PEGAR MEJORADO
  vim.keymap.set('n', '<C-v>', '"+P') -- Pegar con Ctrl+V en modo normal
  vim.keymap.set('v', '<C-c>', '"+y') -- Copiar con Ctrl+C en modo visual
  vim.keymap.set('i', '<C-v>', '<C-r>+') -- Pegar con Ctrl+V en modo insertar
end