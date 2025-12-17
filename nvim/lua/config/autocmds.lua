-- lua/config/autocmds.lua
local function augroup(name)
  return vim.api.nvim_create_augroup("lazyvim_" .. name, { clear = true })
end

-- 1. Resaltar texto al copiar (Highlight Yank)
-- Da un feedback visual (flash) cuando copias con 'y'
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup("highlight_yank"),
  callback = function()
    vim.highlight.on_yank()
  end,
})

-- 2. Redimensionar ventanas si cambia el tamaño de la terminal
vim.api.nvim_create_autocmd({ "VimResized" }, {
  group = augroup("resize_splits"),
  callback = function()
    local current_tab = vim.fn.tabpagenr()
    vim.cmd("tabdo wincmd =")
    vim.cmd("tabnext " .. current_tab)
  end,
})

-- 3. Restaurar la posición del cursor al abrir un archivo
vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup("last_loc"),
  callback = function(event)
    local exclude = { "gitcommit" }
    local buf = event.buf
    if vim.tbl_contains(exclude, vim.bo[buf].filetype) or vim.b[buf].lazyvim_last_loc then
      return
    end
    vim.b[buf].lazyvim_last_loc = true
    local mark = vim.api.nvim_buf_get_mark(buf, '"')
    local lcount = vim.api.nvim_buf_line_count(buf)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- 4. Cerrar ventanas con 'q' (Ayuda, Logs, etc)
vim.api.nvim_create_autocmd("FileType", {
  group = augroup("close_with_q"),
  pattern = {
    "PlenaryTestPopup",
    "help",
    "lspinfo",
    "man",
    "notify",
    "qf",
    "spectre_panel",
    "startuptime",
    "tsplayground",
    "checkhealth",
    "floaterm", 
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
  end,
})

-- 5. Al abrir una terminal: quitar números, quitar corrección ortográfica y entrar en modo Insertar
vim.api.nvim_create_autocmd("TermOpen", {
  group = vim.api.nvim_create_augroup("custom-term-config", { clear = true }),
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.spell = false
    vim.opt_local.signcolumn = "no" -- Quita la columna de iconos de git/errores
    
    -- Opcional: Entrar en modo insertar automáticamente al abrir la terminal
    vim.cmd("startinsert")
  end,
})

-- ==========================================================================
-- AUTO-RESTAURAR SESIÓN (PERSISTENCE)
-- ==========================================================================
-- Si abres Neovim sin argumentos ("nvim"), restaura la sesión anterior automáticamente.

vim.api.nvim_create_autocmd("VimEnter", {
  group = vim.api.nvim_create_augroup("AutoRestoreSession", { clear = true }),
  callback = function()
    -- Solo restaurar si no se pasó ningún archivo como argumento
    if vim.fn.argc() == 0 then
      -- Intentamos cargar la sesión del directorio actual
      require("persistence").load()
    end
  end,
  nested = true, -- Importante para que los buffers carguen su sintaxis correctamente
})