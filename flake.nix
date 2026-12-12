{
  description = "Kuroshio — a balanced blue-indigo dark and light color scheme";

  inputs = {};

  outputs = {self}: {
    lib = {
      palette = builtins.fromJSON (builtins.readFile ./palette.json);

      ports = {
        noctalia = ./ports/noctalia/Kuroshio.json;
        ghostty = {
          dark = ./ports/ghostty/kuroshio-dark;
          light = ./ports/ghostty/kuroshio-light;
        };
        zed = ./ports/zed/kuroshio.json;
        neovim = ./ports/neovim;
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
