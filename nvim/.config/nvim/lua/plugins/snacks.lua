-- Include dotfiles (.gitconfig, .github/, ...) when the snacks picker searches files
-- or greps. snacks passes --no-hidden otherwise, overriding --hidden in ripgreprc.
-- .git/ stays excluded and .gitignore is still respected.
-- The main picker is fzf-lua (see lua/config/options.lua); this applies wherever
-- snacks.picker.grep / snacks.picker.files are still used.
return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        grep = { hidden = true },
        files = { hidden = true },
      },
    },
  },
}
