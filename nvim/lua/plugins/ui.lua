-- lua/plugins/ui.lua
return {
  -- ==========================================================================
  -- INTERFAZ VISUAL (UI) - VERSIÓN LIMPIA
  -- ==========================================================================

  -- 1. EL TEMA (Monokai Pro)
  {
    "loctvl842/monokai-pro.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("monokai-pro").setup({
        filter = "pro", -- Filtros: pro, classic, machine, octagon, spectrum
        background_clear = { "float_win", "toggleterm" },
        terminal_colors = true,
      })
      vim.cmd([[colorscheme monokai-pro]])
    end,
  },

  -- 2. EXPLORADOR DE ARCHIVOS (Neo-tree)
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = { 
      "nvim-lua/plenary.nvim", 
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim" 
    },
    keys = { 
      { "<C-b>", "<cmd>Neotree toggle<cr>", desc = "Explorador de Archivos" } 
    },
    opts = {
      close_if_last_window = true,
      filesystem = {
        filtered_items = { 
          visible = true,
          hide_dotfiles = false,
          hide_gitignored = false,
        },
        follow_current_file = { enabled = true },
        use_libuv_file_watcher = true,
      },
      window = {
        width = 30,
        mappings = {
          ["<space>"] = "none",
        },
      },
    },
  },

  -- 3. BARRA SUPERIOR DE PESTAÑAS (Bufferline)
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        mode = "buffers", 
        separator_style = "slant",
        
        -- === CONFIGURACIÓN DE INTERACCIÓN ===
        show_buffer_close_icons = true,
        show_close_icon = false, -- Oculta el botón global de cerrar (derecha)
        buffer_close_icon = '󰅖', 
        
        -- Funciones del ratón
        close_command = "bdelete! %d",       -- Click en la 'x'
        right_mouse_command = "bdelete! %d", -- Click derecho en la pestaña
        
        -- Integración con LSP y Neo-tree
        diagnostics = "nvim_lsp",
        always_show_bufferline = true,
        offsets = {
          { filetype = "neo-tree", text = "EXPLORADOR", padding = 1, text_align = "center" } 
        },
        sort_by = 'insert_after_current'
      },
    },
  },

  -- 4. BARRA DE ESTADO INFERIOR (Lualine)
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = {
      options = { 
        theme = "monokai-pro",
        globalstatus = true,
        component_separators = '|',
        section_separators = '',
      },
      sections = {
        lualine_c = { { 'filename', path = 1 } }, -- Muestra ruta relativa
      },
    },
  },

  -- 5. GUÍAS DE INDENTACIÓN (Indent Blankline)
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      indent = { char = "│" },
      scope = { enabled = false },
    },
  },

  -- 6. COLOREADO DE CÓDIGOS HEX (Colorizer)
  {
    "NvChad/nvim-colorizer.lua",
    event = "BufReadPre",
    opts = {
      filetypes = { "*", "!lazy", "!neo-tree" },
      user_default_options = {
        mode = "background",
        tailwind = true,
        css = true,
      },
    },
  },

  -- 7. INDICADORES DE GIT EN COLUMNA (Gitsigns)
  -- (Movido aquí desde init.lua porque es puramente visual)
  { 
    "lewis6991/gitsigns.nvim", 
    event = { "BufReadPre", "BufNewFile" },
    opts = {} 
  },
  
  -- 8. PANTALLA DE INICIO (Dashboard)
  {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    dependencies = { {"nvim-tree/nvim-web-devicons"} },
    opts = {
      theme = "hyper",
      config = {
        header = {
          "",
          "   NEOVIM IDE   ",
          "   Code faster  ",
          "",
        },
        shortcut = {
          { desc = "󰈞  Buscar Archivos", group = "@property", action = "Telescope find_files", key = "f" },
          { desc = "󰊄  Buscar Texto", group = "@string", action = "Telescope live_grep", key = "g" },
          { desc = "  Sincronizar", group = "@number", action = "Lazy sync", key = "u" },
          { desc = "󰗼  Salir", group = "@function", action = "q", key = "q" },
        },
        footer = { "" } 
      },
    },
  },
}