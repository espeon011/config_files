{ pkgs, ... }: {
  programs.noctalia = {
    enable = true;
    settings = {
      bar.main = {
        position = "left";
        capsule = true;
        # density = "spacious";
        # floating = true;
        scale = 1.1;
        margin_ends = 0;
        start = [ "control-center" "launcher" "clock" "notifications" "clipboard" ];
        center = [ "workspaces" ];
        end = [ "network" "bluetooth" "volume" "brightness" "battery" ];
      };
      widget = {
        volume.peek = true;
        brightness.peek = true;
        network.peek = true;
        bluetooth.peek = true;
        battery.peek = true;
      };
      # colorSchemes = {
      #   # predefinedScheme = "Noctalia (default)";
      #   predefinedScheme = "Catppuccin";
      # };
      theme = {
        mode = "dark";
        source = "builtin";
        builtin = "Catppuccin";
      };
      location = {
        auto_locate = true;
      };
      weather = {
        enabled = true;
      };
    };
  };

  home.packages = [
    pkgs.luciole
  ];
  gtk.enable = true;
}
