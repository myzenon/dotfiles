return {
  {
    "kylechui/nvim-surround",
    version = "*",
    event = "VeryLazy",
    config = true,
  },
  {
    "nvim-mini/mini.operators", -- replaces ReplaceWithRegister: pr{motion}, prr, visual pr
    event = "VeryLazy",
    opts = {
      replace = { prefix = "pr", reindent_linewise = true },
      -- everything else off (keeps built-in gx = open URL, gr* = LSP)
      evaluate = { prefix = "" },
      exchange = { prefix = "" },
      multiply = { prefix = "" },
      sort = { prefix = "" },
    },
  },
  -- { "inkarkat/vim-ReplaceWithRegister", lazy = false },
  -- { "matze/vim-move", lazy = true },
  -- {
  --   "mg979/vim-visual-multi",
  --   lazy = false,
  --   config = function()
  --     vim.g.VM_maps = {
  --       ["Add Cursor Down"] = "<Tab>j", -- new cursor down
  --       ["Add Cursor Up"] = "<Tab>k", -- new cursor up
  --     }
  --   end,
  -- },
  {
    "folke/flash.nvim", -- replaces easymotion; only <leader>/ (s keys stay for splits)
    opts = {
      modes = { char = { enabled = false } }, -- keep normal f/t/F/T
    },
    keys = function()
      return {
        { "<leader>/", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash jump" },
      }
    end,
  },
  {
    "chrisgrieser/nvim-spider",
    keys = {
      {
        "<leader>e",
        "<cmd>lua require('spider').motion('e')<CR>",
        mode = { "n", "o", "x" },
      },
      {
        "<leader>w",
        "<cmd>lua require('spider').motion('w')<CR>",
        mode = { "n", "o", "x" },
      },
    },
  },
  -- Next target
  -- {
  --   "sustech-data/wildfire.nvim",
  --   event = "VeryLazy",
  --   dependencies = { "nvim-treesitter/nvim-treesitter" },
  --   config = function()
  --     require("wildfire").setup({
  --       keymaps = {
  --         init_selection = "<CR>",
  --         node_incremental = "<CR>",
  --         node_decremental = "<Tab>",
  --       },
  --     })
  --   end,
  -- },
  -- {
  --   "christoomey/vim-tmux-navigator",
  --   cmd = {
  --     "TmuxNavigateLeft",
  --     "TmuxNavigateDown",
  --     "TmuxNavigateUp",
  --     "TmuxNavigateRight",
  --     "TmuxNavigatePrevious",
  --     "TmuxNavigatorProcessList",
  --   },
  --   keys = {
  --     { "<c-h>", "<cmd><C-U>TmuxNavigateLeft<cr>" },
  --     { "<c-j>", "<cmd><C-U>TmuxNavigateDown<cr>" },
  --     { "<c-k>", "<cmd><C-U>TmuxNavigateUp<cr>" },
  --     { "<c-l>", "<cmd><C-U>TmuxNavigateRight<cr>" },
  --     { "<c-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>" },
  --   },
  -- },
  {
    "mluders/comfy-line-numbers.nvim",
    opts = {}, -- default labels: digits 1-5 only (1..5, 11..55, 111..255)
  },
}
