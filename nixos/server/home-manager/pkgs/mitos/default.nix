{
  config,
  inputs,
  pkgs,
  ...
}: let
  tomlFormat = pkgs.formats.toml {};
  mitosPkg = inputs.mitos.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  home.packages = [
    mitosPkg
  ];

  xdg.configFile = {
    "mitos/config.toml".source = tomlFormat.generate "mitos-config.toml" {
      theme = "catppuccin_mocha";
      editor = {
        cursorline = true;
        color-modes = true;
        statusline.right = [
          "diagnostics"
          "branch"
          "selections"
          "position"
          "file-encoding"
        ];
        indent-guides.render = true;
        end-of-line-diagnostics = "hint";
        inline-diagnostics.cursor-line = "error";
        cursor.shape.insert = "bar";
      };
    };

    "mitos/languages.toml".source = config.xdg.configFile."helix/languages.toml".source;
  };
}
