-- lua/plugins/utils.lua
return {
  -- ==========================================================================
  -- 1. FLUJO DE TRABAJO Y EDICIÓN
  -- ==========================================================================

  -- AUTO-GUARDADO: Guarda cambios automáticamente sin molestar
  {
    "pocco81/auto-save.nvim",
    event = { "InsertLeave", "TextChanged" },
    opts = {
      enabled = true,
      execution_message = {
        message = function() return "" end, -- Silencioso
      },
      trigger_events = { "InsertLeave", "TextChanged" },
      debounce_delay = 1000, -- Espera 1s de inactividad
    },
  },

  -- GUÍA DE ATAJOS: Which-Key (Tu "chuleta" al presionar Espacio)
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    init = function()
      vim.o.timeout = true
      vim.o.timeoutlen = 300
    end,
    opts = {},
  },

  -- ENVOLTURAS: Surround (Cambiar "texto" a 'texto' o (texto))
  {
    "kylechui/nvim-surround",
    version = "*", 
    event = "VeryLazy",
    config = function()
        require("nvim-surround").setup({})
    end
  },

  -- ABRIR ENLACES/ARCHIVOS: GX mejorado
  -- Abre URLs, imágenes o PDFs bajo el cursor con el visor de Windows/Linux
  {
    "chrishrb/gx.nvim",
    keys = { { "gx", "<cmd>Browse<cr>", mode = { "n", "x" } } },
    cmd = { "Browse" },
    init = function ()
      vim.g.netrw_nogx = 1
    end,
    dependencies = { "nvim-lua/plenary.nvim" },
    config = true,
  },

  -- ==========================================================================
  -- 2. TERMINAL Y DEVOPS
  -- ==========================================================================

  -- TERMINAL FLOTANTE: Floaterm (Gestor ligero de terminales)
  {
    "voldikss/vim-floaterm",
    cmd = { "FloatermNew", "FloatermToggle" },
    init = function()
      vim.g.floaterm_width = 0.9
      vim.g.floaterm_height = 0.9
      vim.g.floaterm_title = " Terminal ($1/$2) "
    end
  },

  -- SOPORTE ANSIBLE: Detecta playbooks y resalta sintaxis YAML especial
  {
    "pearofducks/ansible-vim",
    event = { "BufReadPre", "BufNewFile" },
    init = function()
      vim.g.ansible_unindent_after_newline = 1
    end,
  },

  -- ==========================================================================
  -- 3. BASES DE DATOS (SQL)
  -- ==========================================================================
  {
    "kristijanhusak/vim-dadbod-ui",
    dependencies = {
      { "tpope/vim-dadbod", lazy = true },
      { "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" }, lazy = true },
    },
    cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
    init = function()
      vim.g.db_ui_use_nerd_fonts = 1 
    end,
  },

  -- ==========================================================================
  -- 4. DOCUMENTACIÓN (MARKDOWN)
  -- ==========================================================================
  
  -- VISTA PREVIA EN NAVEGADOR (Live Server)
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    build = "cd app && npm install", 
    init = function()
      vim.g.mkdp_filetypes = { "markdown" }
    end,
    ft = { "markdown" },
  },

  -- ESTÉTICA "OBSIDIAN" EN EL EDITOR
  -- Oculta los ** y hace que las tablas se vean bonitas
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {
        code = {
            sign = false,
            width = "block",
            right_pad = 1,
        },
        heading = {
            sign = false,
            icons = {},
        },
    },
  },

  -- ==========================================================================
  -- 5. GESTIÓN DE SESIONES (MEMORIA)
  -- ==========================================================================
  -- Permite restaurar ventanas y pestañas al abrir Neovim
  {
    "folke/persistence.nvim",
    event = "BufReadPre", -- Se carga solo cuando empiezas a editar
    opts = {
      -- Opciones básicas (se guarda en .local/share/nvim/sessions)
      options = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "skiprtp" },
      need = 1, -- Mínimo 1 buffer para guardar sesión
    },
  },
}
