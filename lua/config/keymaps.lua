-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("n", "<leader>je", "<cmd>SyntaxpressoCreateJpaEntity<CR>", { desc = "Create JPA Entity" })
vim.keymap.set("n", "<leader>jf", "<cmd>SyntaxpressoCreateEntityField<CR>", { desc = "Create JPA Field" })
vim.keymap.set("n", "<leader>jr", "<cmd>SyntaxpressoCreateEntityRelationship<CR>", { desc = "Create Relationship" })
vim.keymap.set("n", "<leader>jR", "<cmd>SyntaxpressoCreateJpaRepository<CR>", { desc = "Create Repository" })

-- LazyGit commands (LazyVim's <leader>gg and <leader>gG mappings are built in).
vim.api.nvim_create_user_command("LazyGit", function(opts)
  Snacks.lazygit({ cwd = opts.args ~= "" and vim.fn.expand(opts.args) or LazyVim.root.git() })
end, { nargs = "?", complete = "dir", desc = "Open LazyGit at the Git root (or a directory)" })

vim.api.nvim_create_user_command("LazyGitHere", function(opts)
  Snacks.lazygit({ cwd = opts.args ~= "" and vim.fn.expand(opts.args) or vim.fn.getcwd() })
end, { nargs = "?", complete = "dir", desc = "Open LazyGit at the current directory (or a directory)" })

vim.api.nvim_create_user_command("LazyGitLog", function(opts)
  Snacks.lazygit.log({ cwd = opts.args ~= "" and vim.fn.expand(opts.args) or LazyVim.root.git() })
end, { nargs = "?", complete = "dir", desc = "Open LazyGit commit log" })

vim.api.nvim_create_user_command("LazyGitFile", function()
  Snacks.lazygit.log_file()
end, { desc = "Open LazyGit history for the current file" })
