return {
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      -- view-only git in nvim (lazygit does staging/discard); replaces LazyVim's <leader>gh* keys
      on_attach = function(buffer)
        local gs = package.loaded.gitsigns
        local function map(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc, silent = true })
        end
        -- stylua: ignore start
        map("n", "]g", function()
          if vim.wo.diff then vim.cmd.normal({ "]c", bang = true }) else gs.nav_hunk("next") end
        end, "Next Hunk")
        map("n", "[g", function()
          if vim.wo.diff then vim.cmd.normal({ "[c", bang = true }) else gs.nav_hunk("prev") end
        end, "Prev Hunk")
        map("n", "]G", function() gs.nav_hunk("last") end, "Last Hunk")
        map("n", "[G", function() gs.nav_hunk("first") end, "First Hunk")
        map("n", "<leader>gb", gs.blame_line, "Git Blame Line")
        map("n", "<leader>gB", gs.blame, "Git Blame File")
        -- stylua: ignore end
      end,
    },
  },
  {
    "sindrets/diffview.nvim", -- diff + 3-way merge, no keys: :DiffviewOpen, :DiffviewFileHistory %
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
  },
  -- {
  --   "tanvirtin/vgit.nvim",
  --   dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons" },
  --   -- Lazy loading on 'VimEnter' event is necessary.
  --   event = "VimEnter",
  --   config = function()
  --     require("vgit").setup()
  --   end,
  -- },
  {
    "pwntester/octo.nvim", -- kept, no keys: open with :Octo when needed
    keys = function()
      return {}
    end,
  },
}
