return {
  {
    "neovim/nvim-lspconfig",

    opts = {
      servers = {
        djlsp = {
          filetypes = { "htmldjango" },
          root_markers = { "manage.py", ".git" },
        },
      },
    },
  },
}
