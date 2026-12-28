return {
  {
    "JDTWOR/jdtwor-nvim",
    -- Usa el clon de ~/Documents/Personal si existe; si no, el de GitHub.
    dev = true,
    priority = 1000,
    lazy = false,
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "kitty_transparent" },
  },
}
