# Kuroshio for Neovim

Standalone, zero-dependency Dark and Light colorscheme for Neovim (`0.10+`) with full Treesitter, LSP semantic token, diagnostic, and plugin highlight coverage (`snacks.nvim`, `blink.cmp`, `noice.nvim`, `flash.nvim`, `trouble.nvim`, `gitsigns.nvim`, `which-key.nvim`, `mini.nvim`, `grug-far.nvim`, `bufferline.nvim`, `telescope.nvim`, and a native `lualine.nvim` theme).

## Installation

### lazy.nvim

```lua
{
  "xdinterface/kuroshio",
  name = "kuroshio",
  lazy = false,
  priority = 1000,
  config = function(plugin)
    vim.opt.rtp:append(plugin.dir .. "/ports/neovim")
    require("kuroshio").setup({
      -- style = "dark", -- "dark", "light", or nil to follow vim.o.background
      -- transparent = false,
      -- italic_comments = true,
      -- terminal_colors = true,
    })
    vim.cmd.colorscheme("kuroshio")
  end,
}
```

### Nix (`nixCats` / Home Manager)

```nix
# Add the plugin derivation to your startup plugins:
inputs.kuroshio.lib.mkVimPlugin pkgs
```

## Usage

* `:colorscheme kuroshio` — follows `vim.o.background` (defaults to `dark`)
* `:colorscheme kuroshio-dark`
* `:colorscheme kuroshio-light`

### Lualine

```lua
require("lualine").setup({
  options = { theme = "kuroshio" },
})
```
