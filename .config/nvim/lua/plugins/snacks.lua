return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        files = { hidden = true, exclude = { "node_modules", ".git" } },
        explorer = { hidden = true, ignored = true, exclude = { ".git" } },
      },
    },
  },
}
