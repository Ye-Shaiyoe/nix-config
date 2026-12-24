{ pkgs, inputs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    # Terminal & CLI utilities
    vim
    fish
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
    lavat
    gnumake
    rustup
    tokei

    # Setup NyxaraOS
    gcc_multi
    binutils
    nasm
    qemu
    gdb

    # Google Antigravity
    inputs.antigravity-nix.packages.${pkgs.stdenv.hostPlatform.system}.google-antigravity-ide
    inputs.antigravity-nix.packages.${pkgs.stdenv.hostPlatform.system}.google-antigravity-cli

    # AI
    opencode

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
    mpvpaper
    gpu-screen-recorder-gtk
    neovim
  ];
}
