# Kuroshio for Zed

Dark and Light theme family for [Zed](https://zed.dev/).

## Installation

Copy `kuroshio.json` into Zed's themes directory:

```bash
mkdir -p ~/.config/zed/themes
cp kuroshio.json ~/.config/zed/themes/kuroshio.json
```

Then select **Kuroshio Dark** or **Kuroshio Light** in Zed's theme selector (`Ctrl+K Ctrl+T`), or set it in `~/.config/zed/settings.json`:

```json
{
  "theme": {
    "mode": "system",
    "dark": "Kuroshio Dark",
    "light": "Kuroshio Light"
  }
}
```

### Home Manager / Nix

```nix
xdg.configFile."zed/themes/kuroshio.json".source = inputs.kuroshio.lib.ports.zed;
```
