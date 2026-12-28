return {
  -- Integración oficial: filetype, indentación y archivos de resaltado.
  {
    "anomalyco/blood",
    rtp = "editors/nvim",
    lazy = false,

    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "blood",
        callback = function()
          -- Activa el resaltado una vez que el parser esté instalado.
          vim.treesitter.start()
        end,
      })
    end,
  },

  -- Registra el parser oficial de Blood.
  {
    "nvim-treesitter/nvim-treesitter",
    init = function()
      if vim.fn.has("nvim-0.12") == 1 then
        -- nvim-treesitter, rama main.
        vim.api.nvim_create_autocmd("User", {
          pattern = "TSUpdate",
          callback = function()
            require("nvim-treesitter.parsers").blood = {
              install_info = {
                url = "https://github.com/anomalyco/tree-sitter-blood",
              },
            }
          end,
        })
      end
    end,

    opts = function()
      if vim.fn.has("nvim-0.12") == 0 then
        -- nvim-treesitter, rama master.
        local parsers = require("nvim-treesitter.parsers").get_parser_configs()

        parsers.blood = {
          install_info = {
            url = "https://github.com/anomalyco/tree-sitter-blood",
            branch = "main",
            files = { "src/parser.c", "src/scanner.c" },
            generate_requires_npm = false,
            requires_generate_from_grammar = false,
          },
          filetype = "blood",
        }
      end
    end,
  },
}
