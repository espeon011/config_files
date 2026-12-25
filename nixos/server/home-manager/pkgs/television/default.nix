{config, ...}: let
  television-src = config.programs.television.package.src;
in {
  programs.television = {
    enable = true;
    enableFishIntegration = false;
  };

  xdg.configFile."television/config.toml".source = "${television-src}/.config/config.toml";
  # xdg.configFile."television/cable/fish-history.toml".source = "${television-src}/cable/unix/fish-history.toml";

  imports = [
    ./nix-search-tv
  ];
}
