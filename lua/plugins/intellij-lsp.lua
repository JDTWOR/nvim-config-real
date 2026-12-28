return {
  "JetBrains/intellij-lsp.nvim",
  lazy = false,
  dependencies = { "mfussenegger/nvim-dap" },
  opts = {
    -- Keep LazyVim's blink.cmp as the completion frontend.
    completion = false,
    -- Keep the plugin's Java/Kotlin maps under the buffer-local leader.
    keymaps = { prefix = "<localleader>" },
  },
}
