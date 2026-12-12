# Kuroshio for Tmux

Minimal Dark and Light status bar and pane themes for [tmux](https://github.com/tmux/tmux).

## Installation

Copy the config file and source it from `~/.tmux.conf` (or `~/.config/tmux/tmux.conf`):

```bash
mkdir -p ~/.config/tmux/themes
cp kuroshio-dark.conf kuroshio-light.conf ~/.config/tmux/themes/
```

Add to your `tmux.conf`:

```tmux
source-file ~/.config/tmux/themes/kuroshio-dark.conf
```

Reload tmux with `tmux source-file ~/.tmux.conf`.
