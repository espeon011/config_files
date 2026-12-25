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
      shell.polkit_agent = true;
      idle.behavior = {
        lock = {
          enabled = true;
          timeout = 600;
          action = "lock";
        };
        screen-off = {
          enabled = true;
          timeout = 900;
          action = "screen_off";
        };
        suspend = {
          enabled = true;
          timeout = 1200;
          action = "lock_and_suspend";
        };
      };
    };
  };

  home.packages = [
    pkgs.luciole
  ];
  gtk.enable = true;
}
