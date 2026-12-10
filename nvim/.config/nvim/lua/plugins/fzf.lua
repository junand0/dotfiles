-- Alt+w moves focus from the fzf-lua list into the preview window, like the
-- snacks picker. Inside the preview it is a normal window (scroll, /, V + y).
-- Go back with <C-w>p, then press i if typing does not resume.
return {
  "ibhagwan/fzf-lua",
  opts = function()
    -- Same approach LazyVim uses for its own fzf-lua keys: extend the defaults
    -- instead of passing a keymap table, which would replace them.
    require("fzf-lua").config.defaults.keymap.builtin["<M-w>"] = "focus-preview"
  end,
}
