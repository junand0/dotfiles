-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
vim.opt.wrap = true
vim.opt.foldmethod = "manual"
vim.opt.exrc = true
vim.opt.secure = true
vim.g.root_spec = { { ".git" }, "lsp", "cwd" }
-- lazyvim.json has install_version 7, so LazyVim would default to fzf-lua.
-- Use the snacks picker (configured in lua/plugins/snacks.lua).
vim.g.lazyvim_picker = "snacks"
