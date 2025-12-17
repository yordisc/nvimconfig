-- ==========================================================================
-- init.lua (RAÍZ) - El Cerebro de arranque
-- ==========================================================================

-- 1. OPTIMIZACIÓN DE ARRANQUE
if vim.loader then vim.loader.enable() end

-- 2. TECLA LÍDER (Espacio)
-- Es CRÍTICO definir esto antes de cargar cualquier plugin
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- 3. INSTALADOR DE LAZY.NVIM (El motor)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- 4. CARGAR CONFIGURACIONES (Tus archivos de la carpeta lua/config)
-- Si alguno de estos archivos no existe, no dará error crítico, pero es bueno tenerlos
pcall(require, "config.options")
pcall(require, "config.keymaps")
pcall(require, "config.autocmds")

-- 5. CARGAR PLUGINS (Busca en la carpeta lua/plugins)
require("lazy").setup({
  spec = {
    -- Importa automáticamente cualquier archivo dentro de lua/plugins/
    { import = "plugins" },
  },
  ui = { border = "rounded" },
  change_detection = { notify = false }, -- No molestar con avisos de recarga
})