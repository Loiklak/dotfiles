-- Markdown overrides.
-- The lang.markdown extra lints markdown with markdownlint-cli2 via nvim-lint.
-- Disable all markdown lint diagnostics globally by clearing its linters.
return {
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters_by_ft = {
        markdown = {},
        ["markdown.mdx"] = {},
      },
    },
  },
}
