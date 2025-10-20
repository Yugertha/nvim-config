return {
  -- Plenary (dependency)
  { "nvim-lua/plenary.nvim", lazy = true },

  -- Dart/Flutter LSP
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        dartls = {
          cmd = { "/usr/lib/flutter/bin/cache/dart-sdk/bin/dart", "language-server", "--protocol=lsp" },
          filetypes = { "dart" },
          init_options = {
            onlyAnalyzeProjectsWithOpenFiles = false,
            suggestFromUnimportedLibraries = true,
            closingLabels = true,
            outline = true,
            flutterOutline = true,
          },
          settings = {
            dart = {
              completeFunctionCalls = true,
              showTodos = true,
            },
          },
        },
      },
    },
  },

  -- Flutter Tools
  {
    "akinsho/flutter-tools.nvim",
    lazy = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "stevearc/dressing.nvim",
    },
    config = function()
      require("flutter-tools").setup({
        ui = { border = "rounded" },
        decorations = { statusline = { app_version = true, device = true } },
        lsp = {
          color = { enabled = true },
          on_attach = require("lazyvim.util").on_attach,
          capabilities = require("lazyvim.util").capabilities(),
        },
      })
    end,
  },
}
