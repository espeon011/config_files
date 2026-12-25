{ lib, ... }: {
  programs.nix-search-tv = {
    enable = true;
    settings = {
      update_interval = "24h0m0s";
    };
  };

  programs.television.channels.nix-search-tv.metadata.name = lib.mkForce "nix";
}
