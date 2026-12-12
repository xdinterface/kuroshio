{
  description = "Kuroshio — a balanced blue-indigo dark and light color scheme";

  inputs = {};

  outputs = {self}: {
    lib = {
      palette = builtins.fromJSON (builtins.readFile ./palette.json);

      ports = {
        alacritty = {
          dark = ./ports/alacritty/kuroshio-dark.toml;
          light = ./ports/alacritty/kuroshio-light.toml;
        };
        btop = {
          dark = ./ports/btop/kuroshio-dark.theme;
          light = ./ports/btop/kuroshio-light.theme;
        };
        fzf = {
          dark = ./ports/fzf/kuroshio-dark.sh;
          light = ./ports/fzf/kuroshio-light.sh;
        };
        ghostty = {
          dark = ./ports/ghostty/kuroshio-dark;
          light = ./ports/ghostty/kuroshio-light;
        };
        kitty = {
          dark = ./ports/kitty/kuroshio-dark.conf;
          light = ./ports/kitty/kuroshio-light.conf;
        };
        neovim = ./ports/neovim;
        noctalia = ./ports/noctalia/Kuroshio.json;
        starship = {
          dark = ./ports/starship/kuroshio-dark.toml;
          light = ./ports/starship/kuroshio-light.toml;
        };
        tmux = {
          dark = ./ports/tmux/kuroshio-dark.conf;
          light = ./ports/tmux/kuroshio-light.conf;
        };
        vscode = ./ports/vscode;
        wezterm = {
          dark = ./ports/wezterm/kuroshio-dark.toml;
          light = ./ports/wezterm/kuroshio-light.toml;
        };
        zed = ./ports/zed/kuroshio.json;
      };

      mkVimPlugin = pkgs:
        pkgs.vimUtils.buildVimPlugin {
          pname = "kuroshio-nvim";
          version = "0.1.0";
          src = ./ports/neovim;
        };
    };
  };
}
