-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
vim.opt.wrap = true
vim.opt.foldmethod = "manual"
vim.opt.exrc = true
vim.opt.secure = true
vim.g.root_spec = { { ".git" }, "lsp", "cwd" }

-- Clipboard: this container has no X/Wayland clipboard tool, and LazyVim's
-- clipboard=unnamedplus stops Nvim from enabling OSC 52 on its own.
-- Copy goes to the host terminal's clipboard via the OSC 52 escape sequence.
-- Paste reads Nvim's own unnamed register: OSC 52 paste is blocked by many
-- terminals and makes Nvim hang. Paste external text with the terminal's paste key.
local osc52 = require("vim.ui.clipboard.osc52")
local function paste_unnamed()
  return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") }
end
vim.g.clipboard = {
  name = "OSC 52",
  copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
  paste = { ["+"] = paste_unnamed, ["*"] = paste_unnamed },
}
vim.opt.clipboard = "unnamedplus"

-- Main picker (<leader><space>, <leader>/, gd, gr, ...): fzf-lua.
-- Dotfiles are still searched: fzf-lua's file search passes --hidden, and its grep
-- reads ripgreprc (--hidden). Some LazyVim features (<leader>n, git log) always use
-- the snacks picker; lua/plugins/snacks.lua keeps that one consistent.
vim.g.lazyvim_picker = "fzf"
