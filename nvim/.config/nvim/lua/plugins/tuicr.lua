-- Review comments shared with tuicr, sent to the agent through herdr.
-- Plugin: github.com/myzenon/herdr-tuicr-nvim (uses the local clone when it exists).
local dev = vim.fn.expand("~/Projects/herdr-tuicr-nvim")
return {
  {
    "myzenon/herdr-tuicr-nvim",
    dir = vim.uv.fs_stat(dev) and dev or nil,
    cond = vim.fn.executable("tuicr") == 1,
    event = "VeryLazy",
    cmd = "ReviewSession",
    opts = {},
    keys = {
      { "<leader>rc", function() require("herdr_tuicr").add() end, mode = { "n", "x" }, desc = "Review: comment" },
      { "<leader>rs", function() require("herdr_tuicr").send() end, desc = "Review: send to agent" },
      { "<leader>rl", function() require("herdr_tuicr").list() end, desc = "Review: list comments" },
      { "<leader>rd", function() require("herdr_tuicr").delete() end, desc = "Review: delete comment" },
    },
  },
}
