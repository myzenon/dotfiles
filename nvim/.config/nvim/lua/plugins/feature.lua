return {
  -- {
  --   "zbirenbaum/copilot.lua",
  --   cmd = "Copilot",
  --   build = ":Copilot auth",
  --   opts = {
  --     suggestion = {
  --       enabled = true,
  --       auto_trigger = true,
  --       keymap = {
  --         accept = "<C-a>",
  --         accept_word = false,
  --         accept_line = false,
  --         next = "<C-]>",
  --         prev = "<C-[>",
  --         dismiss = "<C-s>",
  --       },
  --     },
  --   },
  -- },
  {
    "monaqa/dial.nvim",
    -- stylua: ignore
    keys = {
      { "<C-a>", function() return require("dial.map").inc_normal() end, expr = true, desc = "Increment" },
      { "<C-x>", function() return require("dial.map").dec_normal() end, expr = true, desc = "Decrement" },
    },
    config = function()
      local augend = require("dial.augend")
      require("dial.config").augends:register_group({
        default = {
          augend.integer.alias.decimal,
          augend.integer.alias.hex,
          augend.date.alias["%Y/%m/%d"],
          augend.constant.alias.bool,
          augend.semver.alias.semver,
          augend.constant.new({ elements = { "let", "const" } }),
        },
      })
    end,
  },
  {
    "hedyhli/outline.nvim",
    keys = {
      {
        "+=",
        "<cmd>Outline<cr>",
        desc = "Symbols Outline",
      },
    },
    cmd = { "Outline", "OutlineOpen" },
    opts = {
      outline_window = { position = "right" },
    },
  },
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    opts = {
      settings = {
        save_on_toggle = true,
        sync_on_ui_close = true,
      },
    },
    keys = function()
      local keys = {
        {
          "<space><space>",
          function()
            local harpoon = require("harpoon")
            harpoon:list():add()
            vim.notify("Add current file to Harpoon", vim.log.levels.INFO, { title = "Harpoon" })
          end,
          desc = "Add current file to Harpoon",
        },
        {
          "<space>q",
          function()
            local harpoon = require("harpoon")
            harpoon.ui:toggle_quick_menu(harpoon:list())
          end,
          desc = "Toggle Harpoon List",
        },
      }
      for i = 1, 9 do
        table.insert(keys, {
          "<space>" .. i,
          function()
            require("harpoon"):list():select(i)
          end,
          desc = "Harpoon to File " .. i,
        })
      end
      return keys
    end,
  },
  -- {
  --   "ahmedkhalf/project.nvim",
  --   config = function()
  --     require("project_nvim").setup({
  --       silent_chdir = false,
  --       patterns = { ".git", "_darcs", ".hg", ".bzr", ".svn", "Makefile", "package.json", "Cargo.toml" },
  --     })
  --   end,
  -- },
  { "michaeljsmith/vim-indent-object", enabled = false }, -- trying snacks scope ii/ai instead
  {
    "johmsalas/text-case.nvim",
    config = function()
      require("textcase").setup({})
    end,
    keys = {
      "ga",
      {
        "ga.",
        function()
          local visual = vim.fn.mode():match("[vV\22]") ~= nil
          if visual then
            vim.cmd("normal! \27")
          end
          local api = require("textcase").api
          local plugin = require("textcase.plugin.plugin")
          local names, lookup = {}, {}
          for _, m in ipairs({
            api.to_upper_case, api.to_lower_case, api.to_snake_case, api.to_dash_case,
            api.to_title_dash_case, api.to_constant_case, api.to_dot_case, api.to_comma_case,
            api.to_phrase_case, api.to_camel_case, api.to_pascal_case, api.to_title_case, api.to_path_case,
          }) do
            lookup[m.desc] = m.method_name
            table.insert(names, m.desc)
          end
          require("fzf-lua").fzf_exec(names, {
            prompt = "Text case> ",
            winopts = { height = 0.4, width = 0.3 },
            actions = {
              ["default"] = function(sel)
                local name = sel and lookup[sel[1]]
                if not name then
                  return
                end
                if visual then
                  vim.cmd("normal! gv")
                  plugin.visual(name)
                else
                  plugin.current_word(name)
                end
              end,
            },
          })
        end,
        mode = { "n", "x" },
        desc = "Text case (fzf)",
      },
    },
    cmd = { "Subs", "TextCaseStartReplacingCommand" },
    lazy = false,
  },
  {
    "stevearc/oil.nvim",
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {
      win_options = {
        signcolumn = "yes:2",
      },
      cleanup_delay_ms = 1000,
      view_options = {
        show_hidden = true,
      },
      watch_for_changes = true,
      keymaps = {
        ["<backspace>"] = { "actions.parent", mode = "n" },
        ["<esc>"] = { "actions.close", mode = "n" },
        ["q"] = { "actions.close", mode = "n" },
        ["g."] = { "actions.open_cwd", mode = "n" },
      },
    },
    -- Optional dependencies
    dependencies = {
      { "nvim-mini/mini.icons", opts = {} },
    },
    -- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
    -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
    lazy = false,
    keys = {
      {
        "sf",
        "<CMD>Oil --float<CR>",
        desc = "Open directory in float",
      },
    },
  },
  {
    "refractalize/oil-git-status.nvim",
    dependencies = {
      "stevearc/oil.nvim",
    },
    config = true,
  },
  {
    "JezerM/oil-lsp-diagnostics.nvim",
    dependencies = { "stevearc/oil.nvim" },
    opts = {},
  },
  -- {
  --   "code-biscuits/nvim-biscuits",
  --   event = "BufRead",
  --   config = {
  --     show_on_start = true,
  --   },
  --   keys = {
  --     {
  --       "<leader>bb",
  --       function()
  --         local nvim_biscuits = require("nvim-biscuits")
  --         nvim_biscuits.BufferAttach()
  --         nvim_biscuits.toggle_biscuits()
  --       end,
  --       mode = "n",
  --       desc = "Enable Biscuits",
  --     },
  --   },
  -- },
  --
  {
    "uga-rosa/translate.nvim",
    opts = {
      default = {
        output = "replace",
      },
    },
  },
  {
    "kiyoon/treesitter-indent-object.nvim",
    enabled = false, -- its keys would hide snacks scope ii/ai
    keys = {
      {
        "ai",
        function()
          require("treesitter_indent_object.textobj").select_indent_outer()
        end,
        mode = { "x", "o" },
        desc = "Select context-aware indent (outer)",
      },
      {
        "aI",
        function()
          require("treesitter_indent_object.textobj").select_indent_outer(true)
        end,
        mode = { "x", "o" },
        desc = "Select context-aware indent (outer, line-wise)",
      },
      {
        "ii",
        function()
          require("treesitter_indent_object.textobj").select_indent_inner()
        end,
        mode = { "x", "o" },
        desc = "Select context-aware indent (inner, partial range)",
      },
      {
        "iI",
        function()
          require("treesitter_indent_object.textobj").select_indent_inner(true, "V")
        end,
        mode = { "x", "o" },
        desc = "Select context-aware indent (inner, entire range) in line-wise visual mode",
      },
    },
  },
}
