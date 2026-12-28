return {
  "folke/noice.nvim",
  opts = {
    views = {
      hover = {
        size = {
          width = "auto",
          height = "auto",
          max_width = 90,
          max_height = 16,
        },
        border = {
          style = "rounded",
          padding = { 1, 2 },
        },
        position = { row = 3, col = 2 },
        win_options = {
          wrap = true,
          linebreak = true,
          winblend = 0,
          winhighlight = {
            Normal = "NormalFloat",
            FloatBorder = "FloatBorder",
          },
        },
      },
    },
  },
}
