return {
  "linux-cultist/venv-selector.nvim",
  dependencies = { "folke/snacks.nvim" },
  ft = "python", -- Load when opening Python files
  keys = { { ",v", "<cmd>VenvSelect<cr>" } }, -- Open picker on keymap
  opts = {
    options = { picker = "snacks" }, -- use LazyVim's built-in picker
    search = {}, -- custom search definitions
  },
}
