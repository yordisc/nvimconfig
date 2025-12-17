-- lua/plugins/coding.lua
return {

  -- ==========================================================================
  -- 1. FORMATEO DE CÓDIGO (Conform)
  -- ==========================================================================
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    opts = {
      -- Definimos qué formateador usar para cada lenguaje
      formatters_by_ft = {
        -- Web Stack
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        css = { "prettier" },
        html = { "prettier" },
        json = { "prettier" },
        angular = { "prettier" },
        
        -- Config / Data / Docs
        yaml = { "prettier" },
        markdown = { "prettier" },
        lua = { "stylua" },
        
        -- Backend / DevOps
        python = { "isort", "black" }, -- Ordenar imports + formatear
        php = { "intelephense" },      -- Usa el LSP (o instala php-cs-fixer)
        sh = { "shfmt" },
        go = { "gofmt" },
        rust = { "rustfmt" },
        
        -- Infraestructura
        terraform = { "terraform_fmt" },
        tf = { "terraform_fmt" },
        hcl = { "terraform_fmt" },
      },
      -- Si no hay formateador específico, intenta usar el LSP
      default_format_opts = {
        lsp_format = "fallback",
      },
    },
  },

  -- ==========================================================================
  -- 2. SINTAXIS Y COLOREADO (Treesitter)
  -- ==========================================================================
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("nvim-treesitter.configs").setup({
        -- Lista Maestra de Lenguajes
        ensure_installed = { 
          "javascript", "typescript", "tsx", "php", "html", "css", -- Web
          "json", "yaml", "sql", "bash", "lua", "dockerfile",      -- Config
          "java", "kotlin", "c", "cpp",                            -- Compilados
          "python", "ruby", "go", "rust",                          -- Backend
          "xml", "angular", "swift",                               -- Específicos
          "markdown", "markdown_inline",                           -- Docs
          "terraform", "hcl", "groovy"                             -- DevOps (Groovy es para Jenkins)
        },
        auto_install = false, 
        highlight = { enable = true, additional_vim_regex_highlighting = false },
        indent = { enable = true },
      })
    end,
  },

  -- ==========================================================================
  -- 3. UTILIDADES DE EDICIÓN
  -- ==========================================================================
  
  -- Cerrado automático de paréntesis () [] {}
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = { check_ts = true },
  },

  -- Comentarios rápidos (Ctrl + /)
  {
    "numToStr/Comment.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
  },

  -- Autocompletado de etiquetas HTML/JSX (<div>...</div>)
  {
    "windwp/nvim-ts-autotag",
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
  },

  -- ==========================================================================
  -- 4. INTELIGENCIA DE CÓDIGO (LSP + MASON + CMP)
  -- ==========================================================================
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/nvim-cmp",
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
      "rafamadriz/friendly-snippets",
      "b0o/schemastore.nvim", -- JSON Schemas
    },
    config = function()
      require("mason").setup({ ui = { border = "rounded" } })

      require("mason-lspconfig").setup({
        -- Servidores a instalar automáticamente
        ensure_installed = {
          -- Web
          "ts_ls", "intelephense", "html", "cssls", "angularls", "jsonls",
          -- Backend
          "pyright", "gopls", "clangd", "solargraph", "sqlls", "lua_ls",
          -- Shell / Scripting
          "bashls", "powershell_es", "perlnavigator",
          -- DevOps / Infra
          "terraformls", "ansiblels", "yamlls", "groovyls", "lemminx", "dockerls",
          -- Mobile / Otros
          "kotlin_language_server", "sourcekit", "cobol_ls"
        },
        automatic_installation = true,
      })

      local lspconfig = require("lspconfig")
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Configuración Visual de Errores (Diagnóstico)
      vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        update_in_insert = false,
        float = { border = "rounded" },
      })
      
      -- Iconos de error
      local signs = { Error = "✘", Warn = "▲", Hint = "⚑", Info = "»" }
      for type, icon in pairs(signs) do
        local hl = "DiagnosticSign" .. type
        vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
      end

      -- HANDLERS (Configuraciones específicas por lenguaje)
      require("mason-lspconfig").setup_handlers({
        -- Default (para la mayoría)
        function(server_name)
          lspconfig[server_name].setup({ capabilities = capabilities })
        end,

        -- PHP (Laravel Stubs)
        ["intelephense"] = function()
          lspconfig.intelephense.setup({
            capabilities = capabilities,
            settings = { intelephense = { stubs = { "laravel", "pdo", "mysqli" } } }
          })
        end,

        -- JSON (Esquemas inteligentes para package.json, etc.)
        ["jsonls"] = function()
          lspconfig.jsonls.setup({
            capabilities = capabilities,
            settings = {
              json = {
                schemas = require('schemastore').json.schemas(),
                validate = { enable = true },
              },
            },
          })
        end,

        -- ANSIBLE (Linting y detección de contexto)
        ["ansiblels"] = function()
          lspconfig.ansiblels.setup({
            capabilities = capabilities,
            settings = {
              ansible = {
                ansible = { path = "ansible" },
                executionEnvironment = { enabled = false },
                python = { interpreterPath = "python" },
                validation = { enabled = true, lint = { enabled = true } }
              }
            }
          })
        end,
        
        -- JENKINS (Usar Groovy Server para Jenkinsfiles)
        ["groovyls"] = function()
            lspconfig.groovyls.setup({
                capabilities = capabilities,
                filetypes = { "groovy", "jenkinsfile" },
            })
        end,
      })

      -- AUTOCOMPLETADO (CMP)
      local cmp = require("cmp")
      local luasnip = require("luasnip")
      require("luasnip.loaders.from_vscode").lazy_load()

      cmp.setup({
        snippet = { expand = function(args) luasnip.lsp_expand(args.body) end },
        window = { completion = cmp.config.window.bordered(), documentation = cmp.config.window.bordered() },
        mapping = cmp.mapping.preset.insert({
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then luasnip.expand_or_jump()
            else fallback() end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then luasnip.jump(-1)
            else fallback() end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "path" },
          { name = "buffer" },
        }),
      })
    end,
  },
}