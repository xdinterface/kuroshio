local palette = require('kuroshio.palette')
local theme = require('kuroshio.theme')

local M = {}

M.config = {
  style = nil, -- 'dark', 'light', or nil to follow vim.o.background
  transparent = false,
  italic_comments = true,
  terminal_colors = true,
  on_colors = nil,
  on_highlights = nil,
}

function M.setup(opts)
  M.config = vim.tbl_deep_extend('force', M.config, opts or {})
end

function M.load(style)
  local chosen = style or M.config.style or (vim.o.background == 'light' and 'light' or 'dark')

  if vim.g.colors_name then
    vim.cmd('hi clear')
  end
  if vim.fn.exists('syntax_on') == 1 then
    vim.cmd('syntax reset')
  end

  vim.o.termguicolors = true
  vim.o.background = chosen == 'light' and 'light' or 'dark'
  vim.g.colors_name = 'kuroshio-' .. chosen

  local colors = palette.get(chosen)
  if type(M.config.on_colors) == 'function' then
    M.config.on_colors(colors)
  end

  local highlights = theme.build(colors, M.config)
  if type(M.config.on_highlights) == 'function' then
    M.config.on_highlights(highlights, colors)
  end

  for group, spec in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, spec)
  end

  if M.config.terminal_colors and colors.ansi then
    for i = 0, 15 do
      vim.g['terminal_color_' .. i] = colors.ansi[i]
    end
  end
end

return M
