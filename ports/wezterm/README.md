# Kuroshio for WezTerm

Dark and Light color schemes for [WezTerm](https://wezfurlong.org/wezterm/).

## Installation

Copy the TOML files into WezTerm's `colors` directory:

```bash
mkdir -p ~/.config/wezterm/colors
cp kuroshio-dark.toml kuroshio-light.toml ~/.config/wezterm/colors/
```

Select the color scheme in `~/.config/wezterm/wezterm.lua`:

```lua
config.color_scheme = "Kuroshio Dark" -- or "Kuroshio Light"
```
