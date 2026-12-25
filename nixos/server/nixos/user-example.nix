# Define a user account. Don't forget to set a password with ‘passwd’.
{...}: {
  users.users = {
    exampleuser = {
      isNormalUser = true;
      description = "exampleuser";
      extraGroups = ["wheel" "video" "render" "vglusers"];
      # packages = with pkgs; [];
    };
  };
}
