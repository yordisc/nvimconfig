-- lua/config/keymaps.lua
-- ==========================================================================
-- KEYMAPS: La fusión perfecta entre Vim y VS Code
-- ==========================================================================

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Líder (Espacio) ya fue definido en init.lua/options.lua, pero por seguridad:
vim.g.mapleader = " "

-- ==========================================================================
-- 1. GESTIÓN DE ARCHIVOS Y VENTANAS (Estilo VS Code)
-- ==========================================================================

-- Guardar (Ctrl + S) - Funciona en Normal, Insert y Visual
map({ "n", "i", "v" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Guardar archivo" })

-- Crear nuevo archivo vacío (Equivalente al botón "+")
map("n", "<leader>n", "<cmd>enew<cr>", { desc = "Nuevo Archivo" })

-- Cerrar pestaña actual (Equivalente a darle a la "x")
-- Ya lo tenías, pero confirmamos:
map("n", "<leader>x", "<cmd>bdelete<cr>", { desc = "Cerrar Pestaña" })

-- Cerrar Buffer/Pestaña actual (Ctrl + W)
-- Usamos Bdelete (del plugin) si existe, o bdelete nativo para no cerrar la ventana
map("n", "<C-w>", "<cmd>bdelete<cr>", { desc = "Cerrar pestaña" })

-- Salir forzadamente de todo (Leader + q)
map("n", "<leader>q", "<cmd>q!<cr>", { desc = "Cerrar Neovim" })

-- Explorador de archivos (Ctrl + B)
map("n", "<C-b>", "<cmd>Neotree toggle<cr>", { desc = "Ver Explorador" })

-- ==========================================================================
-- ARRASTRAR Y SOLTAR (Drag & Drop Helper)
-- ==========================================================================
-- 1. Presiona este atajo
-- 2. Arrastra el archivo a la terminal
-- 3. Dale Enter
map("n", "<leader>o", ":tabnew ", { desc = "Abrir Pestaña (Soltar archivo)" })

-- ==========================================================================
-- 2. NAVEGACIÓN Y PESTAÑAS (Bufferline)
-- ==========================================================================

-- Moverse entre pestañas con TAB y SHIFT-TAB (Solo en modo Normal)
map("n", "<Tab>", "<cmd>BufferLineCycleNext<cr>", { desc = "Siguiente pestaña" })
map("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Pestaña anterior" })

-- Moverse entre Ventanas divididas (Splits) con Ctrl + hjkl
map("n", "<C-h>", "<C-w>h", { desc = "Ventana Izquierda" })
map("n", "<C-j>", "<C-w>j", { desc = "Ventana Abajo" })
map("n", "<C-k>", "<C-w>k", { desc = "Ventana Arriba" })
map("n", "<C-l>", "<C-w>l", { desc = "Ventana Derecha" })

-- Dividir ventanas (Leader + v / Leader + h)
map("n", "<leader>v", "<cmd>vsplit<cr>", { desc = "Dividir Vertical" })
map("n", "<leader>h", "<cmd>split<cr>", { desc = "Dividir Horizontal" })

-- ==========================================================================
-- 3. EDICIÓN MEJORADA
-- ==========================================================================

-- Mover líneas arriba/abajo (Alt + j/k) - ¡La mejor función de VS Code!
map("n", "<A-j>", "<cmd>m .+1<cr>==", { desc = "Bajar línea" })
map("n", "<A-k>", "<cmd>m .-2<cr>==", { desc = "Subir línea" })
map("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Bajar línea" })
map("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Subir línea" })
map("v", "<A-j>", ":m '>+1<cr>gv=gv", { desc = "Bajar bloque" })
map("v", "<A-k>", ":m '<-2<cr>gv=gv", { desc = "Subir bloque" })

-- Indentación mejorada (No pierde la selección al usar < o >)
map("v", "<", "<gv", { desc = "Indentar izquierda" })
map("v", ">", ">gv", { desc = "Indentar derecha" })

-- Copiar y Pegar con el Portapapeles del Sistema
map("v", "<C-c>", '"+y', { desc = "Copiar (Sistema)" }) -- Ctrl+C en visual
map({"n", "v"}, "<leader>y", '"+y', { desc = "Copiar al sistema" })
map({"n", "v"}, "<leader>p", '"+p', { desc = "Pegar del sistema" })

-- Seleccionar todo (Ctrl + a)
map("n", "<C-a>", "gg<S-v>G", { desc = "Seleccionar todo" })

-- Limpiar resaltado de búsqueda con ESC (Muy útil)
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Limpiar resaltado" })

-- ==========================================================================
-- 4. BÚSQUEDA Y COMANDOS (Telescope)
-- ==========================================================================

-- Buscar Archivos (Ctrl + p)
map("n", "<C-p>", "<cmd>Telescope find_files<cr>", { desc = "Buscar archivos" })

-- Buscar Texto en todo el proyecto (Ctrl + Shift + f)
-- Nota: En algunas terminales <C-S-f> no se detecta, usa <leader>f como respaldo
map("n", "<C-S-f>", "<cmd>Telescope live_grep<cr>", { desc = "Buscar texto" })
map("n", "<leader>f", "<cmd>Telescope live_grep<cr>", { desc = "Buscar texto" })

-- Buscar Buffers abiertos (Leader + b)
map("n", "<leader>b", "<cmd>Telescope buffers<cr>", { desc = "Ver pestañas abiertas" })

-- ==========================================================================
-- 5. INTELIGENCIA DE CÓDIGO (LSP)
-- ==========================================================================

-- Formatear documento (Leader + fm)
map("n", "<leader>fm", function() vim.lsp.buf.format({ async = true }) end, { desc = "Formatear código" })

-- Renombrar variable en todo el proyecto (F2) - Estilo VS Code
map("n", "<F2>", function() vim.lsp.buf.rename() end, { desc = "Renombrar variable" })

-- Ir a la definición (gd)
map("n", "gd", function() vim.lsp.buf.definition() end, { desc = "Ir a definición" })

-- Ver información (Hover) al poner el cursor encima (K)
map("n", "K", function() vim.lsp.buf.hover() end, { desc = "Ver documentación" })

-- Acciones de código (Importar auto, arreglar errores) (Leader + ca)
map("n", "<leader>ca", function() vim.lsp.buf.code_action() end, { desc = "Acciones de código" })

-- Comentarios (Ctrl + /)
-- Nota: <C-_> es como la terminal interpreta Ctrl + /
map("n", "<C-_>", function() require("Comment.api").toggle.linewise.current() end, { desc = "Comentar línea" })
map("v", "<C-_>", "<ESC><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<cr>", { desc = "Comentar bloque" })

-- ==========================================================================
-- 6. TERMINAL y TERMINAL FLOTANTE (Floaterm)
-- ==========================================================================

-- Abrir/Ocultar Terminal (Ctrl + t)
-- Funciona igual en modo normal y dentro de la terminal
map("n", "<C-t>", "<cmd>FloatermToggle<cr>", { desc = "Terminal Flotante" })
map("t", "<C-t>", "<cmd>FloatermToggle<cr>", { desc = "Terminal Flotante" })

-- Salir del modo terminal con 'Esc Esc' (Doble escape para evitar conflictos con programas TUI)
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Salir modo terminal" })

-- Opcional: Moverse entre ventanas desde la terminal sin salir primero
-- (Usa Ctrl+h/j/k/l para saltar de la terminal al código directamente)
map("t", "<C-h>", "<cmd>wincmd h<cr>", { desc = "Ir ventana izquierda" })
map("t", "<C-j>", "<cmd>wincmd j<cr>", { desc = "Ir ventana abajo" })
map("t", "<C-k>", "<cmd>wincmd k<cr>", { desc = "Ir ventana arriba" })
map("t", "<C-l>", "<cmd>wincmd l<cr>", { desc = "Ir ventana derecha" })

-- ==========================================================================
-- 7. HERRAMIENTAS DEVOPS (LazyGit & LazyDocker) ---
-- ==========================================================================

-- Git Avanzado (LazyGit)
-- Requiere instalar lazygit en tu sistema: 
-- Windows: winget install lazygit | Linux: buscar en package manager
map("n", "<leader>gg", "<cmd>FloatermNew --height=0.9 --width=0.9 --name=lazygit lazygit<cr>", { desc = "Abrir LazyGit" })

-- Docker Dashboard (LazyDocker)
-- Requiere instalar lazydocker en tu sistema
map("n", "<leader>dd", "<cmd>FloatermNew --height=0.9 --width=0.9 --name=lazydocker lazydocker<cr>", { desc = "Abrir LazyDocker" })

-- ==========================================================================
-- 8. GESTIÓN DE ERRORES E INTELIGENCIA
-- ==========================================================================

-- 1. Ver el error completo en una ventana flotante (Leader + e)
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Ver error completo" })

-- 2. Ir al siguiente/anterior error ( [e / ]e )
map("n", "[e", vim.diagnostic.goto_prev, { desc = "Error anterior" })
map("n", "]e", vim.diagnostic.goto_next, { desc = "Error siguiente" })

-- 3. COPIAR ERROR AL PORTAPAPELES (Leader + ce)
-- Esta función extrae el mensaje de error de la línea actual y lo copia
map("n", "<leader>ce", function()
  local line = vim.fn.line(".") - 1
  local diagnostics = vim.diagnostic.get(0, { lnum = line })
  
  if #diagnostics == 0 then
    print("¡No hay errores en esta línea!")
    return
  end
  
  -- Copiamos el mensaje del primer error encontrado
  local msg = diagnostics[1].message
  vim.fn.setreg("+", msg) -- Registro + es el portapapeles del sistema
  print("Error copiado: " .. string.sub(msg, 1, 30) .. "...")
end, { desc = "Copiar Error a Portapapeles" })

-- ==========================================================================
-- 9. FORMATEO DE CÓDIGO (Estilo VS Code)
-- ==========================================================================

-- Atajo: Alt + Shift + F (En Mac suele ser Option+Shift+F)
-- <M-S-f> significa: Meta (Alt) + Shift + f
map({ "n", "v" }, "<M-S-f>", function()
  require("conform").format({
    lsp_fallback = true, -- Si no hay formateador (prettier), usa el LSP nativo
    async = false,       -- Esperar a que termine para seguir escribiendo
    timeout_ms = 500,    -- Tiempo límite
  })
  print("✨ Archivo formateado")
end, { desc = "Formatear Archivo (VS Code style)" })

-- ==========================================================================
-- 10. GESTIÓN DE SESIONES (PERSISTENCE)
-- ==========================================================================

-- Restaurar la sesión del directorio actual (útil si trabajas en proyectos distintos)
map("n", "<leader>qs", function() require("persistence").load() end, { desc = "Restaurar Sesión Actual" })

-- Restaurar la ÚLTIMA sesión que tuviste (no importa en qué carpeta estabas)
map("n", "<leader>ql", function() require("persistence").load({ last = true }) end, { desc = "Restaurar Última Sesión Global" })

-- Detener la grabación de sesión (por si quieres cerrar sin guardar estado)
map("n", "<leader>qd", function() require("persistence").stop() end, { desc = "Detener grabación de sesión" })



