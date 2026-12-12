local palette = require('kuroshio.palette')
local c = palette.get(vim.o.background == 'light' and 'light' or 'dark')

return {
  normal = {
    a = { bg = c.blue, fg = c.bg_dark1, gui = 'bold' },
    b = { bg = c.surface, fg = c.blue },
    c = { bg = c.bg_dark, fg = c.fg_dark },
  },
  insert = {
    a = { bg = c.green, fg = c.bg_dark1, gui = 'bold' },
    b = { bg = c.surface, fg = c.green },
  },
  visual = {
    a = { bg = c.violet, fg = c.bg_dark1, gui = 'bold' },
    b = { bg = c.surface, fg = c.violet },
  },
  replace = {
    a = { bg = c.red, fg = c.bg_dark1, gui = 'bold' },
    b = { bg = c.surface, fg = c.red },
  },
  command = {
    a = { bg = c.yellow, fg = c.bg_dark1, gui = 'bold' },
    b = { bg = c.surface, fg = c.yellow },
  },
  terminal = {
    a = { bg = c.teal, fg = c.bg_dark1, gui = 'bold' },
    b = { bg = c.surface, fg = c.teal },
  },
  inactive = {
    a = { bg = c.bg_dark, fg = c.comment },
    b = { bg = c.bg_dark, fg = c.comment },
    c = { bg = c.bg_dark, fg = c.comment },
  },
}
