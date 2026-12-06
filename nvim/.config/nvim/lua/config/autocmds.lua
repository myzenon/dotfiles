-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

-- Plain markdown while editing (rendered view is the markview split, which sets its own conceal).
-- JSON conceal is already off in LazyVim.
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function(ev)
    if vim.bo[ev.buf].buftype == "" then
      vim.opt_local.conceallevel = 0
    end
  end,
})

-- Auto Inlay Hints disable on insert
-- vim.api.nvim_create_autocmd("InsertEnter", {
--   pattern = "*",
--   command = "lua vim.lsp.inlay_hint.enable(false)",
-- })
--
-- vim.api.nvim_create_autocmd("InsertLeave", {
--   pattern = "*",
--   command = "lua vim.lsp.inlay_hint.enable(true)",
-- })
