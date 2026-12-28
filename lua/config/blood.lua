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

if vim.fn.executable("blood") == 1 then
  vim.lsp.enable("blood")
end
