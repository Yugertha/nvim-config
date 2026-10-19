return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokyonight", -- change to your colorscheme
    },
  },

  {
    "xiyaowong/transparent.nvim",
    lazy = false,
    config = function()
      require("transparent").setup({
        groups = {
          "Normal",
          "NormalNC",
          "NormalFloat",
          "FloatBorder",
          "SignColumn",
          "EndOfBuffer",
        },
        extra_groups = {
          "Normal",
          "NvimTreeNormal",
          "NeoTreeNormal",
          "TelescopeNormal",
          "TelescopeBorder",
          "WhichKeyFloat",
        },
        exclude_groups = {},
      })

      vim.cmd("TransparentEnable")
    end,
  },
}
