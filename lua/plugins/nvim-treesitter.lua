return {
  "nvim-treesitter/nvim-treesitter",
  opts = {
    ensure_installed = {
      "lua",
      "vim",
      "markdown",
      "markdown_inline",
      "htmldjango",
      "java", -- 👈 ESTE ES EL QUE TE FALTA
    },
    highlight = {
      enable = true,
    },
  },
}
