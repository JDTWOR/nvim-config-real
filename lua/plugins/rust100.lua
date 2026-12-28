return {
  "JDTWOR/rust-100.nvim",
  lazy = false,
  config = function()
    require("rust100").setup({
      auto_setup = true,
      auto_check = true,
      course_root = vim.fn.expand("~/Documents/Personal/04-estudio/100-exercises-to-learn-rust"),
      backend_course_root = vim.fn.expand("~/Documents/Personal/04-estudio/rust-backend-labs"),
    })
  end,
}
