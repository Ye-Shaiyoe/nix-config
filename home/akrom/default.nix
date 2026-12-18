{ ... }:

{
  imports = [
    ./git.nix
    ./shell.nix
  ];

  home = {
    username = "akrom";
    homeDirectory = "/home/akrom";
    stateVersion = "26.11";
  };

  programs.home-manager.enable = true;
}
