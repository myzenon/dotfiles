-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- Increment/Decrement
-- keymap.set("n", "+", "<C-a>")
-- keymap.set("n", "-", "<C-x>")

-- Delete a word backwards
keymap.set("n", "dbw", "vb_d")

-- Select all
-- keymap.set("n", "<C-a>", "gg<S-v>G")

-- Disable continuations
keymap.set("n", "<Leader>o", "o<Esc>^Da", opts)
keymap.set("n", "<Leader>O", "O<Esc>^Da", opts)



-- Split window
keymap.set("n", "sd", ":split<Return>", opts)
keymap.set("n", "sv", ":vsplit<Return>", opts)

-- Move window
keymap.set("n", "sh", "<C-w>h")
keymap.set("n", "sk", "<C-w>k")
keymap.set("n", "sj", "<C-w>j")
keymap.set("n", "sl", "<C-w>l")

-- Move / swap window (same as Ctrl+w H/J/K/L/x)
keymap.set("n", "sH", "<C-w>H", { desc = "Move window far left" })
keymap.set("n", "sJ", "<C-w>J", { desc = "Move window to bottom" })
keymap.set("n", "sK", "<C-w>K", { desc = "Move window to top" })
keymap.set("n", "sL", "<C-w>L", { desc = "Move window far right" })
keymap.set("n", "sx", "<C-w>x", { desc = "Swap with next window" })
keymap.set("n", "<leader>sh", "<C-w>H", { desc = "Move window far left" })
keymap.set("n", "<leader>sj", "<C-w>J", { desc = "Move window to bottom" })
keymap.set("n", "<leader>sk", "<C-w>K", { desc = "Move window to top" })
keymap.set("n", "<leader>sl", "<C-w>L", { desc = "Move window far right" })
keymap.set("n", "<leader>sx", "<C-w>x", { desc = "Swap with next window" })

-- Resize window
keymap.set("n", "<C-w><left>", "<C-w><")
keymap.set("n", "<C-w><right>", "<C-w>>")
keymap.set("n", "<C-w><up>", "<C-w>+")
keymap.set("n", "<C-w><down>", "<C-w>-")

-- Scroll window
keymap.set("n", "<C-d>", "<C-d>zz")
keymap.set("n", "<C-u>", "<C-u>zz")

-- Diagnostics
-- keymap.set("n", "<C-j>", function()
--   vim.diagnostic.goto_next()
-- end, opts)

-- Inlay Hints
Snacks.toggle.inlay_hints():map("<leader>i")


-- Remove LazyVim's Git Browse + copy URL (lazygit does that; <leader>gB is gitsigns blame file)
pcall(vim.keymap.del, { "n", "x" }, "<leader>gB")
pcall(vim.keymap.del, { "n", "x" }, "<leader>gY")

-- Move lines: LazyVim's built-in move on Alt+Shift+J/K (Hyprland uses Alt+J/K for focus)
keymap.set("n", "<M-J>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
keymap.set("n", "<M-K>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
keymap.set("i", "<M-J>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
keymap.set("i", "<M-K>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
keymap.set("v", "<M-J>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
keymap.set("v", "<M-K>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })

-- System clipboard on demand (clipboard = "" keeps y/p inside nvim). Replaces vim-system-copy.
-- Uses nvim's built-in "+ register: pbcopy (mac), wl-copy (linux), vim.g.clipboard (WSL), win32yank (windows).
keymap.set({ "n", "x" }, "cp", '"+y', { desc = "Copy to system clipboard" })
keymap.set("n", "cP", '"+yy', { desc = "Copy line to system clipboard" })
keymap.set({ "n", "x" }, "cv", '"+pr', { remap = true, desc = "Replace with system clipboard" })
keymap.set("n", "cV", "<cmd>put +<cr>", { desc = "Paste system clipboard below" })

-- g* versions of paste/replace (pr/prr still work; gp waits a little because of gpr)
keymap.set({ "n", "x" }, "gp", "p", { desc = "Paste (same as p)" })
keymap.set({ "n", "x" }, "gpr", "pr", { remap = true, desc = "Replace with register (same as pr)" })
keymap.set("n", "gprr", "prr", { remap = true, desc = "Replace line with register (same as prr)" })

-- Zen mode: command only (Snacks zen replaces zen-mode.nvim); no <leader>uz / <leader>uZ keys
vim.api.nvim_create_user_command("ZenMode", function()
  Snacks.zen()
end, { desc = "Zen mode (Snacks)" })
pcall(vim.keymap.del, "n", "<leader>uz")
pcall(vim.keymap.del, "n", "<leader>uZ")
