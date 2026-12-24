{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules
  ];

  networking.hostName = "nixosbtw";

  users.users.akrom = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "libvirtd"
      "networkmanager"
      "dialout"
    ];
    shell = pkgs.fish;
    packages = with pkgs; [
      tree
    ];
  };

  # Jangan ubah stateVersion setelah instalasi awal kecuali tahu dampaknya.
  system.stateVersion = "26.11";
}
