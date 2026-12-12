# Kuroshio for Ghostty

Dark and Light themes for [Ghostty](https://ghostty.org/).

## Installation

Copy the theme files to Ghostty's themes directory:

```bash
mkdir -p ~/.config/ghostty/themes
cp kuroshio-dark kuroshio-light ~/.config/ghostty/themes/
```

Add to `~/.config/ghostty/config`:

```ini
# Single mode
theme = kuroshio-dark

# Or automatic dark/light switching
theme = dark:kuroshio-dark,light:kuroshio-light
```

*(If you already use Noctalia's built-in `ghostty` template with the Kuroshio palette, Ghostty receives these colors automatically.)*
