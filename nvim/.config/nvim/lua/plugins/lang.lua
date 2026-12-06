return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "css-lsp",
        "cssmodules-language-server",
        -- "bacon-ls",
        -- "eslint_d",
        "html-lsp",
        "json-lsp",
        "dockerfile-language-server",
        "stylua",
        "shellcheck",
        "shfmt",
        "rust-analyzer",
        -- "tailwindcss-language-server",
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "css",
        "gitignore",
        "http",
        "rust",
        "tsx",
        "toml",
        "json",
        "yaml",
        "html",
        "lua",
        "markdown",
        "markdown_inline",
        "scss",
        "sql",
        "python",
      },
    },
  },
}
