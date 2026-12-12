# Kuroshio for Alacritty

Dark and Light themes for [Alacritty](https://alacritty.org/).

## Installation

Copy the desired theme into your Alacritty config directory:

```bash
mkdir -p ~/.config/alacritty/themes
cp kuroshio-dark.toml kuroshio-light.toml ~/.config/alacritty/themes/
```

Import it in `~/.config/alacritty/alacritty.toml`:

```toml
[general]
import = ["~/.config/alacritty/themes/kuroshio-dark.toml"]
```

Replace `kuroshio-dark.toml` with `kuroshio-light.toml` for the light variant.
