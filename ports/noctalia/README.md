# Kuroshio for Noctalia

Custom v2 palette (Dark + Light + 16 ANSI terminal colors) for [Noctalia](https://github.com/noctalia-dev/noctalia).

## Installation

Copy `Kuroshio.json` into Noctalia's palettes directory:

```bash
mkdir -p ~/.config/noctalia/palettes
cp Kuroshio.json ~/.config/noctalia/palettes/Kuroshio.json
```

Then enable it in `~/.config/noctalia/config.toml`:

```toml
[theme]
mode           = "dark" # or "light"
source         = "custom"
custom_palette = "Kuroshio"
```

### Home Manager / Nix

```nix
xdg.configFile."noctalia/palettes/Kuroshio.json".source = inputs.kuroshio.lib.ports.noctalia;

programs.noctalia.settings.theme = {
  mode = "dark";
  source = "custom";
  custom_palette = "Kuroshio";
};
```
