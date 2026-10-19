return {
  "obsidian-nvim/obsidian.nvim",
  version = "*",
  ft = "markdown",
  cmd = "Obsidian",
  dependencies = { "nvim-lua/plenary.nvim" },

  keys = {
    { "<leader>on", "<cmd>Obsidian new<cr>", desc = "New note" },
    { "<leader>oo", "<cmd>Obsidian quick_switch<cr>", desc = "Open note" },
    { "<leader>os", "<cmd>Obsidian search<cr>", desc = "Search vault" },
    { "<leader>od", "<cmd>Obsidian today<cr>", desc = "Daily note" },
    { "<leader>ob", "<cmd>Obsidian backlinks<cr>", desc = "Backlinks" },
    { "<leader>ot", "<cmd>Obsidian tags<cr>", desc = "Tags" },
    { "<leader>op", "<cmd>Obsidian paste_img<cr>", desc = "Paste image" },
    { "<leader>or", "<cmd>Obsidian rename<cr>", desc = "Rename note" },
    { "<leader>ol", "<cmd>Obsidian open<cr>", desc = "Open in Obsidian app" },
  },

  opts = {
    legacy_commands = false, -- use the new `:Obsidian <subcommand>` style only

    workspaces = {
      { name = "notes", path = "~/Documents/overlord/" }, -- change this
    },

    daily_notes = {
      folder = "daily",
      date_format = "%Y-%m-%d",
    },

    templates = {
      folder = "templates",
    },

    attachments = {
      folder = "attachments",
    },

    -- "markdown" links render with snacks.image; use "wiki" if you prefer [[links]]
    link = { style = "wiki" },

    picker = { name = "snacks.picker" },

    -- render-markdown (from LazyVim's markdown extra) already draws the UI
    ui = { enable = false },
  },
}
