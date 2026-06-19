return {
  "MeanderingProgrammer/render-markdown.nvim",

  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-mini/mini.nvim",
  },

  ft = { "markdown", "Avante" },

  opts = {
    preset = "obsidian",

    render_modes = { "n", "c", "t" },

    anti_conceal = {
      enabled = true,
      ignore = {
        code_background = true,
        sign = true,
      },
    },

    heading = {
      enabled = true,

      sign = false,

      position = "inline",

      width = "full",

      border = true,

      border_virtual = false,

      left_pad = 1,
      right_pad = 2,

      icons = {
        "󰼏 ",
        "󰎨 ",
        "󰼑 ",
        "󰎲 ",
        "󰼓 ",
        "󰎴 ",
      },

      above = "▁",
      below = "▔",
    },

    code = {
      enabled = true,

      sign = false,

      style = "full",

      width = "full",

      border = "thin",

      position = "left",

      language_icon = true,
      language_name = true,

      left_pad = 2,
      right_pad = 2,

      min_width = 60,

      inline = true,

      inline_pad = 1,

      disable_background = { "diff" },
    },

    bullet = {
      enabled = true,

      icons = {
        "●",
        "◆",
        "○",
        "◇",
      },

      left_pad = 1,
    },

    checkbox = {
      enabled = true,

      unchecked = {
        icon = "󰄱 ",
      },

      checked = {
        icon = "󰱒 ",
      },

      custom = {
        todo = {
          raw = "[-]",
          rendered = "󰥔 ",
          highlight = "RenderMarkdownTodo",
        },
      },
    },

    quote = {
      enabled = true,
      icon = "▋",
    },

    pipe_table = {
      enabled = true,
      preset = "round",
      cell = "padded",
    },

    callout = {
      note = {
        raw = "[!NOTE]",
        rendered = "󰋽 Note",
        highlight = "RenderMarkdownInfo",
      },

      tip = {
        raw = "[!TIP]",
        rendered = "󰌶 Tip",
        highlight = "RenderMarkdownSuccess",
      },

      warning = {
        raw = "[!WARNING]",
        rendered = "󰀪 Warning",
        highlight = "RenderMarkdownWarn",
      },

      danger = {
        raw = "[!DANGER]",
        rendered = "󱐌 Danger",
        highlight = "RenderMarkdownError",
      },
    },

    dash = {
      enabled = true,
      icon = "─",
      width = "full",
    },

    indent = {
      enabled = true,

      per_level = 2,

      skip_level = 1,

      icon = "▏",
    },

    link = {
      enabled = true,

      wiki = {
        enabled = true,
        icon = "󱗖 ",
      },

      hyperlink = "󰌹 ",
    },

    latex = {
      enabled = true,
      position = "center",
    },

    html = {
      enabled = false,
    },

    win_options = {
      conceallevel = {
        default = 0,
        rendered = 3,
      },

      concealcursor = {
        default = "nc",
        rendered = "",
      },
    },
  },

  config = function(_, opts)
    require("render-markdown").setup(opts)

    vim.api.nvim_set_hl(0, "RenderMarkdownCode", {
      bg = "#1e1e2e",
    })

    vim.api.nvim_set_hl(0, "RenderMarkdownCodeInline", {
      bg = "#313244",
    })

    vim.api.nvim_set_hl(0, "RenderMarkdownH1Bg", {
      bg = "#1e1e2e",
      bold = true,
    })

    vim.api.nvim_set_hl(0, "RenderMarkdownH2Bg", {
      bg = "#181825",
      bold = true,
    })
  end,
}
