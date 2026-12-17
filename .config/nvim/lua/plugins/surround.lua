return {
  -- Use tpope/vim-surround style mappings (ys / ds / cs) for mini.surround.
  "nvim-mini/mini.surround",
  -- Override the lazy-load trigger keys (default is gs*) so the new
  -- mappings actually load the plugin.
  keys = {
    { "ys", desc = "Add surrounding", mode = { "n", "v" } },
    { "yss", desc = "Add surrounding to line" },
    { "ds", desc = "Delete surrounding" },
    { "cs", desc = "Replace surrounding" },
    { "S", desc = "Add surrounding (visual)", mode = "x" },
  },
  opts = {
    mappings = {
      add = "ys", -- e.g. ysiw" -> surround inner word with "
      delete = "ds", -- e.g. ds"  -> delete surrounding "
      replace = "cs", -- e.g. cs"' -> replace " with '
      -- Disable the rest (use defaults you don't need set to "")
      find = "",
      find_left = "",
      highlight = "",
      update_n_lines = "",
      suffix_last = "",
      suffix_next = "",
    },
    -- Surround whole line with `yss<char>` (tpope behavior).
    -- mini doesn't ship this, so we add a custom search method below.
  },
  config = function(_, opts)
    require("mini.surround").setup(opts)

    -- tpope-style visual mode: select, press S<char> to surround.
    vim.keymap.set("x", "S", [[:<C-u>lua MiniSurround.add('visual')<CR>]], { silent = true, desc = "Surround selection" })

    -- tpope-style `yss<char>`: surround the current line.
    vim.keymap.set("n", "yss", "ys_", { remap = true, desc = "Surround current line" })
  end,
}
