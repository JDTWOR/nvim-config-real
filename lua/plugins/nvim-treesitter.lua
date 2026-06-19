return {
  "nvim-treesitter/nvim-treesitter",
  opts = {
    ensure_installed = {
      "lua",
      "vim",
      "markdown",
      "markdown_inline",
      "java", -- 👈 ESTE ES EL QUE TE FALTA
    },
    highlight = {
      enable = true,
    },
  },
}
