-- PHP overrides (Symfony 8 + PHP 8.4).
-- The lang.php extra defaults to phpcs for linting and a generic php-cs-fixer for
-- formatting. This project uses php-cs-fixer + PHPStan and NOT phpcs (CodeSniffer),
-- so we align both with the project's own tooling.
return {
  -- Don't run phpcs: real-time diagnostics come from intelephense, and PHPStan is run
  -- in a terminal / CI (kept out of the editor on purpose).
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters_by_ft = {
        php = {},
      },
    },
  },

  -- Format PHP with the PROJECT's php-cs-fixer binary + .php-cs-fixer.dist.php ruleset,
  -- so saving (or <Space>cf) matches the CI / lefthook style check exactly.
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = function(_, opts)
      local util = require("conform.util")
      opts.formatters = opts.formatters or {}
      -- Merged over conform's builtin php_cs_fixer (keeps its `fix $FILENAME` args).
      opts.formatters.php_cs_fixer = {
        -- find_executable walks up from the file's dir, so this resolves to the nearest
        -- vendor/ (i.e. backend/app/vendor/) regardless of nvim's cwd.
        command = util.find_executable({ "vendor/bin/php-cs-fixer" }, "php-cs-fixer"),
        -- run from the dir that holds the ruleset so it's always applied.
        cwd = util.root_file({ ".php-cs-fixer.dist.php", ".php-cs-fixer.php" }),
      }
    end,
  },
}
