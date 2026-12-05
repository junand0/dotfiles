return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      flavour = "mocha",
      transparent_background = true,
      integrations = {
        fzf = true,
        gitsigns = true,
        mason = true,
        mini = true,
        neotree = true,
        noice = true,
        snacks = true,
        which_key = true,
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      -- Not plain "catppuccin": Neovim 0.12 ships its own colors/catppuccin.vim,
      -- which shadows the plugin and ignores the opts above.
      colorscheme = "catppuccin-mocha",
    },
  },
}
