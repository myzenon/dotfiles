-- Spell check for code (replaces spelunker.vim): cspell via nvim-lint, shown as info.
local spell_fts = {
  "lua",
  "javascript",
  "javascriptreact",
  "typescript",
  "typescriptreact",
  "python",
  "rust",
  "sh",
  "css",
  "scss",
  "html",
  "json",
  "yaml",
  "toml",
  "markdown",
}

return {
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      for _, ft in ipairs(spell_fts) do
        opts.linters_by_ft[ft] = opts.linters_by_ft[ft] or {}
        table.insert(opts.linters_by_ft[ft], "cspell")
      end
    end,
  },
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "cspell" } },
  },
}
