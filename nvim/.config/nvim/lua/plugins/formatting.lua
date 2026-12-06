-- All formatting goes through conform.
-- JS/TS/JSON/CSS: prettier if the project has a prettier config, otherwise biome.
local web = {
  "javascript",
  "javascriptreact",
  "typescript",
  "typescriptreact",
  "json",
  "jsonc",
  "css",
  "scss",
}

local prettier_files = {
  ".prettierrc",
  ".prettierrc.json",
  ".prettierrc.yml",
  ".prettierrc.yaml",
  ".prettierrc.json5",
  ".prettierrc.js",
  ".prettierrc.cjs",
  ".prettierrc.mjs",
  ".prettierrc.ts",
  ".prettierrc.toml",
  "prettier.config.js",
  "prettier.config.cjs",
  "prettier.config.mjs",
  "prettier.config.ts",
}

local function has_prettier(bufnr)
  if vim.fs.root(bufnr, prettier_files) then
    return true
  end
  local pkg = vim.fs.root(bufnr, "package.json")
  if pkg then
    local ok, data = pcall(vim.fn.readfile, pkg .. "/package.json")
    if ok and table.concat(data, "\n"):find('"prettier"%s*:') then
      return true
    end
  end
  return false
end

local function web_formatter(bufnr)
  if has_prettier(bufnr) then
    return { "prettier" }
  end
  if vim.fs.root(bufnr, { "biome.json", "biome.jsonc", ".biome.json", ".biome.jsonc" }) then
    return { "biome-check" }
  end
  return { "biome" } -- no config: biome uses your nvim indent (2 spaces)
end

return {
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      for _, ft in ipairs(web) do
        opts.formatters_by_ft[ft] = web_formatter
      end
      opts.formatters_by_ft.rust = { "rustfmt" }
      opts.formatters_by_ft.python = { "ruff_organize_imports", "ruff_format" }
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = { servers = { biome = {} } }, -- lints only in projects with biome.json
  },
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "biome" } },
  },
}
