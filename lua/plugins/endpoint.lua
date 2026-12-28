return {
  "zerochae/endpoint.nvim",
  dependencies = {
    "folke/snacks.nvim",
  },
  cmd = { "Endpoint", "EndpointRefresh" },
  config = function()
    require("endpoint").setup({
      picker = {
        type = "snacks",
        options = {
          snacks = {},
        },
        previewer = {
          enable_highlighting = true,
        },
      },

      cache = {
        mode = "session",
      },
      ui = {
        show_icons = false,
        show_method = true,
        methods = {
          GET = { color = "EndpointGET" },
          POST = { color = "EndpointPOST" },
          PUT = { color = "EndpointPUT" },
          DELETE = { color = "EndpointDELETE" },
          PATCH = { color = "EndpointPATCH" },
          ROUTE = { color = "Identifier" },
        },
      },
    })
  end,
}
