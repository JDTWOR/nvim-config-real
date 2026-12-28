-- Reconoce archivos .blood.
vim.filetype.add({
  extension = {
    blood = "blood",
  },
})

-- Configura el servidor incluido con Blood.
vim.lsp.config("blood", {
  cmd = { "blood", "lsp" },
  filetypes = { "blood" },
  root_markers = { "workspace.blood", "package.blood", ".git" },
})

vim.lsp.enable("blood")
