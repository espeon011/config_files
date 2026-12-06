{ ... }: {
  xdg.enable = true;
  home.preferXdgDirectories = true;

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };
}
