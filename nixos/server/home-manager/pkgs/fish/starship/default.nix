{pkgs, ...}: let
  catppuccin-starship = pkgs.catppuccin.override {
    themeList = ["starship"];
    variant = "mocha";
  };
in {
  programs.starship = {
    enable = true;
    enableBashIntegration = false; # bash 起動時は starship を off にする

    settings = {
      palette = "catppuccin_mocha";

      palettes.catppuccin_mocha =
        (builtins.fromTOML (builtins.readFile "${catppuccin-starship}/starship/mocha.toml"))
        .palettes
        .catppuccin_mocha;

      status = {
        disabled = false;
        pipestatus = true;
        pipestatus_format = "\\[$pipestatus\\] => [$symbol$common_meaning$signal_name$maybe_int]($style) "; # デフォルトの最後に空白を入れただけ
        pipestatus_segment_format = "[$symbol$status]($style)";
        symbol = "×";
      };

      # 色合いは極力 https://github.com/helix-editor/helix/blob/master/runtime/themes/catppuccin_mocha.toml に合わせる
      character = {
        success_symbol = "[ INS ](fg:base bg:green)";
        error_symbol = "[ INS ](fg:base bg:green)";
        vimcmd_symbol = "[ NOR ](fg:base bg:lavender)";
        vimcmd_replace_one_symbol = "[ REP ](fg:base bg:red)";
        vimcmd_replace_symbol = "[ REP ](fg:base bg:red)";
        vimcmd_visual_symbol = "[ SEL ](fg:base bg:flamingo)";
      };

      format = "$all$character$status\\$ ";
    };
  };
}
