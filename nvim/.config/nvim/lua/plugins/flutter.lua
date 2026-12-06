-- Flutter / Dart setup. Set to true to bring it back.
local enabled = false

if not enabled then
  return {}
end

return {
  {
    "akinsho/flutter-tools.nvim",
    lazy = false,
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>fs", "<cmd>FlutterRun<CR>", desc = "Flutter Run" },
      { "<leader>fe", "<cmd>FlutterEmulators<CR>", desc = "Flutter Emulators" },
      { "<leader>fc", "<cmd>FlutterLogClear<CR>", desc = "Flutter Log Clear" },
      { "<leader>fo", "<cmd>FlutterOutlineToggle<CR>", desc = "Flutter Outline Toggle" },
      { "<leader>fq", "<cmd>FlutterQuit<CR>", desc = "Flutter Quit" },
      { "<leader>fr", "<cmd>FlutterRestart<CR>", desc = "Flutter Restart" },
      { "<leader>fR", "<cmd>FlutterReload<CR>", desc = "Flutter Reload" },
      { "<leader>fd", "<cmd>FlutterVisualDebug<CR>", desc = "Flutter Visual Debug" },
      { "<leader>fC", "<cmd>FzfLua commands query=Flutter<CR>", desc = "Flutter Commands" },
    },
    opts = {
      ui = { border = "rounded" },
      decorations = {
        statusline = { app_version = false, device = true },
      },
      widget_guides = { enabled = false },
      dev_log = { enabled = true, open_cmd = "edit" },
      dev_tools = { autostart = false, auto_open_browser = false },
      outline = { open_cmd = "30vnew", auto_open = false },
      lsp = {
        color = {
          enabled = true,
          background = true,
          foreground = true,
          virtual_text = true,
          virtual_text_str = "■",
        },
        settings = {
          showTodos = true,
          completeFunctionCalls = true,
          enableSnippets = true,
        },
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "dart" },
      indent = { disable = { "dart" } }, -- treesitter indent is buggy for Dart
    },
  },
}
