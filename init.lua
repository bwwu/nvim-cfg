vim.opt.number = true

require("config.lazy")
vim.opt.list = true -- Turn on whitespace character visualization
vim.opt.listchars = {
  tab = "» ",      -- Show tabs as '» ' followed by spaces
  trail = "•",     -- Show trailing spaces as small dots
  nbsp = "␣",      -- Show non-breaking spaces
  extends = "›",   -- Character to show in the last column when text wraps offscreen
  precedes = "‹",  -- Character to show in the first column when text wraps offscreen
}

