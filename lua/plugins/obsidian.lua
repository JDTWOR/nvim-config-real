return {
  "obsidian-nvim/obsidian.nvim",
  version = "*",
  lazy = true,
  ft = "markdown",

  dependencies = {
    "nvim-lua/plenary.nvim",
  },

  opts = {
    legacy_commands = false,

    workspaces = {
      {
        name = "personal",
        path = "~/Documents/Vault",
      },
    },

    daily_notes = {
      folder = "daily",
      date_format = "%Y-%m-%d",
      alias_format = "%B %-d, %Y",
      default_tags = { "daily-notes" },
    },

    completion = {
      blink = true,
      min_chars = 2,
    },

    new_notes_location = "notes_subdir",

    notes_subdir = "notes",

    link = {
      style = "wiki",
    },

    ui = {
      enable = true,
    },
  },

  keys = {
    { "<leader>on", "<cmd>ObsidianNew<cr>", desc = "New note" },
    { "<leader>ot", "<cmd>ObsidianToday<cr>", desc = "Today's note" },
    { "<leader>of", "<cmd>ObsidianQuickSwitch<cr>", desc = "Find note" },
    { "<leader>os", "<cmd>ObsidianSearch<cr>", desc = "Search text" },
  },
}
