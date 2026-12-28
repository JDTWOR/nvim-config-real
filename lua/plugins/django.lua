return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "django-template-lsp", "djlint" })
    end,
  },
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        htmldjango = { "djlint" },
      },
      linters = {
        djlint = {
          args = {
            "--profile",
            "django",
            "--linter-output-format",
            "{line}:{code}: {message}",
            "-",
          },
        },
      },
    },
  },
}
