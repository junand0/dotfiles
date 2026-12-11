return {
  "folke/snacks.nvim",
  keys = {
    {
      "<leader>gj",
      function()
        Snacks.terminal("jjui", { cwd = LazyVim.root(), win = { position = "float", width = 0.9, height = 0.9 } })
      end,
      desc = "jjui (Jujutsu)",
    },
  },
}
