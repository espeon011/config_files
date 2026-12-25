{
  config,
  lib,
  pkgs,
  ...
}: let
  television-src = config.programs.television.package.src;
in {
  programs.television = {
    enable = true;
    enableFishIntegration = false;

    # Cargo 1.100 で OUT_DIR が1階層深くなったことへの対処
    # nixpkgs か television 本体で直ったら消す
    package = pkgs.television.overrideAttrs (old: {
      postPatch =
        (old.postPatch or "")
        + ''
          substituteInPlace build.rs --replace-fail '.nth(4)' '.nth(5)'
        '';
    });
  };

  xdg.configFile."television/config.toml".source = "${television-src}/.config/config.toml";
  xdg.configFile."television/cable/fish-history.toml" = lib.mkIf config.programs.fish.enable {
    source = "${television-src}/cable/unix/fish-history.toml";
  };
  xdg.configFile."television/cable/fish-alias.toml" = lib.mkIf config.programs.fish.enable {
    source = ./fish-alias.toml;
  };

  imports = [
    ./nix-search-tv
  ];
}
