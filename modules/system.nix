{ ... }:

{
  time.hardwareClockInLocalTime = true;
  time.timeZone = "Asia/Jakarta";

  i18n.defaultLocale = "en_US.UTF-8";
  console.keyMap = "us";

  networking.networkmanager.enable = true;

  services.fwupd.enable = true;
  services.smartd = {
    enable = true;
    autodetect = true;
  };
  services.openssh.enable = true;

  programs.fish.enable = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
}
