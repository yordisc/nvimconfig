-- lua/plugins/init.lua
return {
  -- ==========================================================================
  -- NÚCLEO DEL EDITOR Y NAVEGACIÓN
  -- ==========================================================================

  -- 1. BUSCADOR UNIVERSAL (Telescope)
  -- El corazón para encontrar archivos, textos y comandos
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.6", -- Usamos una versión estable
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      defaults = {
        -- Ignorar carpetas basura en las búsquedas
        file_ignore_patterns = { 
          "node_modules", ".git", "vendor", "target", "dist", ".idea", ".vscode" 
        },
        -- Configuración visual
        prompt_prefix = "🔍 ",
        selection_caret = " ",
        path_display = { "truncate" },
        sorting_strategy = "ascending",
        layout_config = {
          horizontal = { prompt_position = "top", preview_width = 0.55 },
          vertical = { mirror = false },
          width = 0.87,
          height = 0.80,
          preview_cutoff = 120,
        },
      },
    },
  },

  -- ==========================================================================
  -- INTELIGENCIA ARTIFICIAL (AI)
  -- ==========================================================================

  -- 2. CODEIUM (Tu copiloto gratuito)
  -- Sugerencias de código en tiempo real (Phantom text)
  {
    "Exafunction/codeium.vim",
    event = "BufEnter",
    config = function ()
      -- 1. Desactivamos atajos por defecto
      vim.g.codeium_disable_bindings = 1
      
      -- 2. [CRÍTICO] EVITAR ERROR E21:
      -- Prohibimos a Codeium activarse en ventanas de sistema (Dashboard, Explorador, etc.)
      vim.g.codeium_filetypes = {
        ["neo-tree"] = false,
        ["dashboard"] = false,
        ["TelescopePrompt"] = false,
        ["floaterm"] = false,
        ["lazy"] = false,
        ["mason"] = false,
        ["markdown"] = true, 
      }
      
      -- 3. Atajos personalizados
      vim.keymap.set('i', '<C-g>', function () return vim.fn['codeium#Accept']() end, { expr = true, silent = true })
      vim.keymap.set('i', '<M-]>', function() return vim.fn['codeium#CycleCompletions'](1) end, { expr = true, silent = true })
      vim.keymap.set('i', '<M-[>', function() return vim.fn['codeium#CycleCompletions'](-1) end, { expr = true, silent = true })
      vim.keymap.set('i', '<C-x>', function() return vim.fn['codeium#Clear']() end, { expr = true, silent = true })
    end
  },
}