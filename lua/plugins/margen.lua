-- En una hoja solo se sugieren enlaces: si no, Enter aceptaría una palabra.
local function links()
  local before = vim.api.nvim_get_current_line():sub(1, vim.api.nvim_win_get_cursor(0)[2])
  return before:find("%[%[[^%]]*$") and { "lsp" } or {}
end

return {
  {
    "JDTWOR/margen.nvim",
    dev = true, -- Usa ~/Documents/Personal/margen.nvim
    lazy = false,
    opts = { vault = "~/Documents/Margen", history = true },
    keys = {
      { "<leader>mm", "<cmd>Margen notas<cr>", desc = "Hojas" },
      { "<leader>mn", "<cmd>Margen nueva<cr>", desc = "Hoja nueva" },
      { "<leader>mh", "<cmd>Margen hoy<cr>", desc = "Hoja de hoy" },
      { "<leader>ma", "<cmd>Margen apunta<cr>", desc = "Apuntar en la hoja de hoy" },
      { "<leader>ms", "<cmd>Margen buscar<cr>", desc = "Buscar en las hojas" },
      { "<leader>ml", "<cmd>Margen enlaces<cr>", desc = "Quién enlaza aquí" },
      { "<leader>mr", "<cmd>Margen renombrar<cr>", desc = "Renombrar la hoja" },
      { "<leader>mv", "<cmd>Margen historial<cr>", desc = "Versiones de la hoja" },
      { "<leader>mp", "<cmd>Margen pdf<cr>", desc = "Hoja en PDF" },
      { "<leader>mf", "<cmd>Margen foco<cr>", desc = "Foco en el párrafo" },
    },
  },
  {
    "saghen/blink.cmp",
    optional = true,
    opts = { sources = { per_filetype = { margen = links, margennota = links, margendiagrama = {} } } },
  },
}
