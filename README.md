<p align="center">
  <img src="assets/logo.png" width="144" alt="Kuroshio logo" />
</p>

<h1 align="center">Kuroshio</h1>

<p align="center">
  <a href="#palette">Palette</a> &middot;
  <a href="#ports">Ports</a> &middot;
  <a href="#nix-flake">Nix Flake</a>
</p>

<p align="center">
  <img src="assets/palette-bar.svg" alt="Kuroshio palette strip" />
</p>

<p align="center">
  A balanced blue-indigo dark and light color scheme inspired by <strong>Tokyo Night</strong>, <strong>Night Owl</strong>, and <strong>Nord</strong>.<br />
  Named after the <em>Kuroshio</em> (黒潮, "Black Tide"), pairing a neutral-cool deep ink canvas with crisp, restrained accents.
</p>

<p align="center">
  <img src="assets/windows-preview.svg" alt="Kuroshio Light and Dark preview" />
</p>

---

## Ports

Each port lives in its own directory with dedicated installation instructions:

| Category | App | Modes | Guide |
| --- | --- | --- | --- |
| **Desktop** | Noctalia | Dark &middot; Light | [`ports/noctalia/`](ports/noctalia/README.md) |
| **Editors** | Neovim (+ Lualine) | Dark &middot; Light | [`ports/neovim/`](ports/neovim/README.md) |
| | Visual Studio Code | Dark &middot; Light | [`ports/vscode/`](ports/vscode/README.md) |
| | Zed | Dark &middot; Light | [`ports/zed/`](ports/zed/README.md) |
| **Terminals** | Alacritty | Dark &middot; Light | [`ports/alacritty/`](ports/alacritty/README.md) |
| | Ghostty | Dark &middot; Light | [`ports/ghostty/`](ports/ghostty/README.md) |
| | Kitty | Dark &middot; Light | [`ports/kitty/`](ports/kitty/README.md) |
| | WezTerm | Dark &middot; Light | [`ports/wezterm/`](ports/wezterm/README.md) |
| **CLI & TUI** | btop | Dark &middot; Light | [`ports/btop/`](ports/btop/README.md) |
| | fzf | Dark &middot; Light | [`ports/fzf/`](ports/fzf/README.md) |
| | Starship | Dark &middot; Light | [`ports/starship/`](ports/starship/README.md) |
| | Tmux | Dark &middot; Light | [`ports/tmux/`](ports/tmux/README.md) |

---

## Palette

The canonical machine-readable palette lives in [`palette.json`](palette.json).

<details>
<summary><strong>Kuroshio Dark</strong> (<code>#161925</code>)</summary>

| Role | Hex | Usage |
| --- | --- | --- |
| `bg` | `#161925` | Primary background |
| `bg_dark` | `#11131e` | Sidebars, floats, popups |
| `bg_dark1` | `#0c0e17` | Deepest chrome & shadows |
| `surface` | `#1d2233` | Elevated panels & tabs |
| `bg_highlight` | `#252b40` | Cursor line & hover |
| `selection` | `#2c3b5e` | Visual selection |
| `border` / `border_focus` | `#313a55` / `#5a8cd9` | Inactive / focused borders |
| `comment` | `#5d6a8c` | Comments & muted metadata |
| `fg_dark` | `#9ba7c8` | Secondary text |
| `fg` | `#c9d3ee` | Primary foreground |
| `blue` | `#77b0ff` | Functions, primary accent |
| `teal` | `#65dec8` | Properties, attributes, interfaces |
| `cyan` | `#78d2f2` | Operators, builtins, links |
| `violet` | `#b594f6` | Keywords, control flow |
| `green` | `#9ad67d` | Strings, success |
| `yellow` | `#ebbd72` | Types, classes, warnings |
| `orange` | `#ed9564` | Numbers, booleans, constants |
| `red` | `#f06f85` | Errors, tags, deletions |

</details>

<details>
<summary><strong>Kuroshio Light</strong> (<code>#eff2f8</code>)</summary>

| Role | Hex | Usage |
| --- | --- | --- |
| `bg` | `#eff2f8` | Primary background |
| `bg_dark` | `#e3e7f2` | Sidebars, floats, popups |
| `bg_dark1` | `#d8deec` | Deepest chrome & shadows |
| `surface` | `#e6eaf5` | Elevated panels & tabs |
| `bg_highlight` | `#dfe5f2` | Cursor line & hover |
| `selection` | `#c5d4ee` | Visual selection |
| `border` / `border_focus` | `#c6cfe2` / `#245dc2` | Inactive / focused borders |
| `comment` | `#6b7899` | Comments & muted metadata |
| `fg_dark` | `#475270` | Secondary text |
| `fg` | `#262e44` | Primary foreground |
| `blue` | `#245dc2` | Functions, primary accent |
| `teal` | `#0d7063` | Properties, attributes, interfaces |
| `cyan` | `#0c6c8e` | Operators, builtins, links |
| `violet` | `#6344bc` | Keywords, control flow |
| `green` | `#306e2d` | Strings, success |
| `yellow` | `#875c0c` | Types, classes, warnings |
| `orange` | `#a6481e` | Numbers, booleans, constants |
| `red` | `#b82e47` | Errors, tags, deletions |

</details>

---

## Nix Flake

`flake.nix` has zero external flake inputs and exposes `lib.palette`, `lib.ports.<app>`, and `lib.mkVimPlugin pkgs`.

---

## License

[MIT](LICENSE)
