-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Use intelephense for PHP (better Symfony/Doctrine completion than the default phpactor)
vim.g.lazyvim_php_lsp = "intelephense"

vim.opt.spelllang = { "en", "fr" }
