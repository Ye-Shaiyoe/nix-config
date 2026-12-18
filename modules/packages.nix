{ pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    # Terminal & CLI utilities
    vim
    hyfetch
    kitty
    git
    wget
    fastfetch
    curl
    htop
    os-prober
    tree
    pciutils
    usbutils
    python3
    screen
    minicom
    picocom
    tio
    smartmontools
    iotop
    btop

    # Google Antigravity
    antigravity-ide-fhs

    # Niri utilities
    fuzzel
    xwayland-satellite
    wl-clipboard
    swayidle
    swaylock
    libnotify
    alacritty

    # KDE apps
    kdePackages.dolphin
    kdePackages.gwenview
    kdePackages.konsole

    # Produktivitas
    firefox
    arduino-ide
  ];
}
