return {
  {
    "neovim/nvim-lspconfig",

    opts = {
      servers = {
        gopls = {},
        djlsp = {
          filetypes = { "htmldjango" },
          root_markers = { "manage.py", ".git" },
        },
      },
    },
  },
}
