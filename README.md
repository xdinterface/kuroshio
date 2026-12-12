# Kuroshio (黒潮)

A balanced blue-indigo dark and light color scheme inspired by **Tokyo Night**, **Night Owl**, and **Nord**.

Named after the *Kuroshio* ("Black Tide")—the deep cobalt-blue ocean current flowing north past Japan—this palette pairs a calm, neutral-cool ink canvas with crisp, restrained accents designed for long coding sessions without harsh glare or overly pastel neon tones.

<!-- Add screenshots here once ready -->
## Previews

> Screenshots coming soon. In the meantime, open [`preview/index.html`](preview/index.html) locally in a browser for an interactive Dark/Light preview and live palette comparison.

---

## Palette

### Dark

| Role | Hex | Usage |
| --- | --- | --- |
| `bg` | `#161925` | Primary background |
| `bg_dark` | `#11131e` | Sidebars, floats, popups |
| `bg_dark1` | `#0c0e17` | Deepest chrome & shadows |
| `surface` | `#1d2233` | Elevated panels & tabs |
| `bg_highlight` | `#252b40` | Cursor line & hover states |
| `selection` | `#2c3b5e` | Visual selection |
| `border` / `border_focus` | `#313a55` / `#5a8cd9` | Inactive / focused borders |
| `comment` | `#5d6a8c` | Comments & muted metadata |
| `fg_dark` | `#9ba7c8` | Secondary text |
| `fg` | `#c9d3ee` | Primary foreground |
| `blue` | `#77b0ff` | Functions, methods, primary accent |
| `teal` | `#65dec8` | Properties, attributes, interfaces |
| `cyan` | `#78d2f2` | Operators, builtins, links |
| `violet` | `#b594f6` | Keywords, control flow |
| `green` | `#9ad67d` | Strings, success |
| `yellow` | `#ebbd72` | Types, classes, warnings |
| `orange` | `#ed9564` | Numbers, booleans, constants |
| `red` | `#f06f85` | Errors, tags, deletions |

### Light

| Role | Hex | Usage |
| --- | --- | --- |
| `bg` | `#eff2f8` | Primary background |
| `bg_dark` | `#e3e7f2` | Sidebars, floats, popups |
| `bg_dark1` | `#d8deec` | Deepest chrome & shadows |
| `surface` | `#e6eaf5` | Elevated panels & tabs |
| `bg_highlight` | `#dfe5f2` | Cursor line & hover states |
| `selection` | `#c5d4ee` | Visual selection |
| `border` / `border_focus` | `#c6cfe2` / `#245dc2` | Inactive / focused borders |
| `comment` | `#6b7899` | Comments & muted metadata |
| `fg_dark` | `#475270` | Secondary text |
| `fg` | `#262e44` | Primary foreground |
| `blue` | `#245dc2` | Functions, methods, primary accent |
| `teal` | `#0d7063` | Properties, attributes, interfaces |
| `cyan` | `#0c6c8e` | Operators, builtins, links |
| `violet` | `#6344bc` | Keywords, control flow |
| `green` | `#306e2d` | Strings, success |
| `yellow` | `#875c0c` | Types, classes, warnings |
| `orange` | `#a6481e` | Numbers, booleans, constants |
| `red` | `#b82e47` | Errors, tags, deletions |

The canonical palette definition lives in [`palette.json`](palette.json).

---

## Ports

| App | Path | Modes |
| --- | --- | --- |
| **Noctalia** (v2 custom palette) | [`ports/noctalia/Kuroshio.json`](ports/noctalia/Kuroshio.json) | Dark + Light |
| **Neovim** (+ Lualine theme) | [`ports/neovim/`](ports/neovim/) | Dark + Light |
| **Ghostty** | [`ports/ghostty/`](ports/ghostty/) | Dark + Light |
| **Zed** | [`ports/zed/kuroshio.json`](ports/zed/kuroshio.json) | Dark + Light |

---

## Installation

### Noctalia

Copy [`ports/noctalia/Kuroshio.json`](ports/noctalia/Kuroshio.json) to `~/.config/noctalia/palettes/Kuroshio.json` and select it in your Noctalia config:

```toml
[theme]
mode           = "dark" # or "light"
source         = "custom"
custom_palette = "Kuroshio"
```

### Neovim

With `lazy.nvim` (pointing at the `ports/neovim` subdirectory):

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
    })
    vim.cmd.colorscheme("kuroshio")
  end,
}
```

Available colorschemes: `kuroshio`, `kuroshio-dark`, `kuroshio-light`. A matching Lualine theme is included (`theme = "kuroshio"`).

### Ghostty

Copy [`ports/ghostty/kuroshio-dark`](ports/ghostty/kuroshio-dark) and [`ports/ghostty/kuroshio-light`](ports/ghostty/kuroshio-light) to `~/.config/ghostty/themes/`, then set:

```ini
theme = dark:kuroshio-dark,light:kuroshio-light
```

*(If you use Noctalia's built-in `ghostty` template with the Kuroshio palette, Ghostty receives the exact same colors automatically.)*

### Zed

Copy [`ports/zed/kuroshio.json`](ports/zed/kuroshio.json) to `~/.config/zed/themes/kuroshio.json`, then select **Kuroshio Dark** or **Kuroshio Light** in Zed's theme picker.

### Nix Flake

`flake.nix` has zero external flake inputs and exports all ports plus a Neovim plugin builder:

```nix
{
  inputs.kuroshio.url = "github:xdinterface/kuroshio";

  # In Home Manager:
  xdg.configFile."noctalia/palettes/Kuroshio.json".source = inputs.kuroshio.lib.ports.noctalia;
  xdg.configFile."zed/themes/kuroshio.json".source = inputs.kuroshio.lib.ports.zed;

  # Neovim plugin derivation:
  # inputs.kuroshio.lib.mkVimPlugin pkgs
}
```

---

## License

[MIT](LICENSE)
