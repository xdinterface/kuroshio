# Kuroshio for Kitty

Dark and Light themes for [Kitty](https://sw.kovidgoyal.net/kitty/).

## Installation

Copy the theme files into your Kitty config directory:

```bash
mkdir -p ~/.config/kitty/themes
cp kuroshio-dark.conf kuroshio-light.conf ~/.config/kitty/themes/
```

Include your preferred variant in `~/.config/kitty/kitty.conf`:

```conf
include themes/kuroshio-dark.conf
```

For automatic dark/light switching on Kitty `0.38+`, copy `kuroshio-dark.conf` to `~/.config/kitty/dark-theme.auto.conf` and `kuroshio-light.conf` to `~/.config/kitty/light-theme.auto.conf`.
