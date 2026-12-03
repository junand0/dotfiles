return {
  {
    "clabby/difftastic.nvim",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "folke/snacks.nvim",
    },
    config = function()
      -- Jujutsu repositories (the lab server) use jj; plain Git checkouts use git.
      local in_jj_repo = vim.fs.find(".jj", { upward = true, type = "directory" })[1] ~= nil
      require("difftastic-nvim").setup({
        download = true,
        vcs = in_jj_repo and "jj" or "git",
        snacks_picker = {
          enabled = true,
        },
      })
    end,
  },
}
