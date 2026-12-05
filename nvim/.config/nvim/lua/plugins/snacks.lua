-- Include dotfiles (.gitconfig, .github/, ...) in grep and file search by default.
-- snacks passes --no-hidden otherwise, overriding --hidden in ripgreprc.
-- .git/ stays excluded and .gitignore is still respected.
return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        grep = { hidden = true }, -- <leader>/ and <leader>sg
        files = { hidden = true }, -- <leader><space> and <leader>ff
      },
    },
  },
}
