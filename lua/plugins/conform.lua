return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        go = { "goimports", "gofmt" },
        python = { "ruff_organize_imports", "ruff_format" },
        htmldjango = { "djlint" },
      },
      formatters = {
        djlint = {
          args = { "--profile", "django", "--reformat", "-" },
        },
      },
    },
  },
}
