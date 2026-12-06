-- lazygit float: transparent, with a rounded frame and padding around it.
-- nvim can't pad inside a terminal window, so a slightly bigger empty "frame" float
-- with the border is drawn behind lazygit.
local function open_frame(self)
  local cfg = vim.api.nvim_win_get_config(self.win)
  local buf = vim.api.nvim_create_buf(false, true)
  self.frame = vim.api.nvim_open_win(buf, false, {
    relative = "editor",
    row = math.floor(cfg.row) - 2, -- 1 row padding + border
    col = math.floor(cfg.col) - 2, -- 1 col padding + border
    width = cfg.width + 2,
    height = cfg.height + 2,
    border = "rounded",
    style = "minimal",
    focusable = false,
    zindex = (cfg.zindex or 50) - 1,
  })
  -- grey border: Comment color, no background
  local grey = vim.api.nvim_get_hl(0, { name = "Comment", link = false }).fg
  vim.api.nvim_set_hl(0, "LazygitFrame", { fg = grey })
  vim.wo[self.frame].winhighlight = "Normal:Normal,FloatBorder:LazygitFrame"
end

local function close_frame(self)
  if self.frame and vim.api.nvim_win_is_valid(self.frame) then
    vim.api.nvim_win_close(self.frame, true)
  end
  self.frame = nil
end

return {
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = { enabled = false },
      image = { enabled = true },
      styles = {
        lazygit = {
          border = "none",
          width = 0.88,
          height = 0.84,
          wo = { winhighlight = "Normal:Normal,NormalNC:Normal" },
          on_win = open_frame,
          on_close = close_frame,
        },
      },
    },
  },
}
