-- lua/plugins/testing.lua

return {
  -- ==========================================================================
  -- 1. TESTING (Ejecutar tests visualmente)
  -- ==========================================================================
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "antoinemadec/FixCursorHold.nvim",
      "nvim-treesitter/nvim-treesitter",
      -- Adaptadores para tus lenguajes
      "nvim-neotest/neotest-jest", -- JS/TS
      "olimorris/neotest-phpunit", -- PHP/Laravel
    },
    config = function()
      require("neotest").setup({
        adapters = {
          require("neotest-jest")({
            jestCommand = "npm test --",
            env = { CI = true },
            cwd = function() return vim.fn.getcwd() end,
          }),
          require("neotest-phpunit"),
        },
        -- Ventana flotante pequeña para ver errores
        output = { open_on_run = true },
        status = { virtual_text = true }, -- Muestra "✓" o "x" al lado del código
      })
    end,
    -- Atajos para Testing
    keys = {
      { "<leader>tt", function() require("neotest").run.run() end, desc = "Correr test actual" },
      { "<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Correr archivo entero" },
      { "<leader>to", function() require("neotest").output.open({ enter = true }) end, desc = "Ver salida del test" },
    },
  }, 
 }