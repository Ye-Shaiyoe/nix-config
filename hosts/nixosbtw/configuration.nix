# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:


let
  sddm-astronaut = (pkgs.sddm-astronaut.override {
    embeddedTheme = "hyprland_kath";
    themeConfig = {
      Background = "Backgrounds/wallpaper_ku.mp4";
      BackgroundPlaceholder = "Backgrounds/wallpaper_ku.png";
      ScreenWidth = "1366";
      ScreenHeight = "768";
    };
  }).overrideAttrs (oldAttrs: {
    installPhase = oldAttrs.installPhase + ''
      chmod u+w $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/
      cp ${../../assets/wallpaper_ku.mp4} $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/wallpaper_ku.mp4
      cp ${../../assets/wallpaper_ku.png} $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/wallpaper_ku.png
    '';
  });
in

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  #boot.loader.systemd-boot.enable = true;
  #boot.loader.efi.canTouchEfiVariables = true;
  
  boot.loader = {
    systemd-boot.enable = false;
    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint = "/boot";
    };
    grub = {
      enable = true; 
      devices = [ "nodev" ] ;
      efiSupport = true;
      useOSProber = true;
      default = "saved";

    };

    timeout = 10;
  };
  boot.kernelPackages = pkgs.linuxPackages;  
  #sinkrong jam
  time.hardwareClockInLocalTime = true;
  #zram
  zramSwap = {
    enable = true;
    memoryPercent = 50;
    algorithm = "zstd";
  };
  
  hardware.cpu.intel.updateMicrocode = true;
  hardware.enableRedistributableFirmware = true;

  networking.hostName = "nixosbtw"; # Define your hostname.
  
  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Jakarta";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  console.keyMap = "us";

  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  # Enable the X11 windowing system.
  # services.xserver.enable = true;
  services.fwupd.enable = true;  

  # Configure keymap in X11
  # services.xserver.xkb.layout = "us";
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  # Enable CUPS to print documents.
  # services.printing.enable = true;
  # Aktifkan daemon libvirt & QEMU/KVM
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      runAsRoot = true;
      swtpm.enable = true; # Opsional: untuk dukungan TPM 2.0 (misal Windows 11)
    };
  };
  # Aktifkan aplikasi GUI Virt-Manager
  programs.virt-manager.enable = true;

  #berbagi USB dari host ke vm
  virtualisation.spiceUSBRedirection.enable = true;

  # Enable sound.
  # services.pulseaudio.enable = true;
  # OR
  # services.pipewire = {
  #   enable = true;
  #   pulse.enable = true;
  # };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.akrom = {
    isNormalUser = true;
    extraGroups = [ "wheel" "libvirtd" "networkmanager" "dialout" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

  services.smartd = {
    enable = true;
    autodetect = true;
  };

  # programs.firefox.enable = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  #google tools
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    # package penting & jalan di terminal
    vim hyfetch kitty git wget fastfetch curl htop os-prober tree pciutils usbutils python3 screen minicom picocom tio smartmontools iotop btop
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
    # Kde :
    kdePackages.dolphin
    kdePackages.gwenview
    kdePackages.konsole
    # SDDM theme
    sddm-astronaut
    # produktif:
    firefox
    arduino-ide
    # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  ];

  #GUI konfigurasi:
  #KDE
  services.desktopManager.plasma6.enable = true;
  
 # Niri Wayland compositor
  programs.niri.enable = true;

  ## Dux Shell
  #programs.dux-shell = {
  #  enable = true;
  #  systemd.enable = false; # Mencegah Dux berjalan otomatis di semua desktop (seperti KDE)
  #};
  programs.dux-shell.enable = false;
  
  #sddm
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "sddm-astronaut-theme";
    extraPackages = with pkgs; [
      kdePackages.qtmultimedia   # wajib buat background video
      kdePackages.qtsvg          # jaga-jaga, dipakai theme
      kdePackages.qtvirtualkeyboard  # jaga-jaga, buat keyboard virtual
    ];
  };

  systemd.services.display-manager.environment.QML2_IMPORT_PATH =
    lib.concatStringsSep ":" [
      "${pkgs.kdePackages.qtmultimedia}/lib/qt-6/qml"
      "${pkgs.kdePackages.qtsvg}/lib/qt-6/qml"
      "${pkgs.kdePackages.qtvirtualkeyboard}/lib/qt-6/qml"
    ];

  #default Session
  services.displayManager.defaultSession = "plasma";

  #intel graphic
  hardware.graphics.enable = true;
  #Audio
  services.pipewire = { 
    enable = true;
    pulse.enable = true;
  };
  
  #obs studio
  programs.obs-studio = {
    enable = true;

    # Opsional: dukungan CUDA / NVENC untuk Nvidia
    # package = (pkgs.obs-studio.override { cudaSupport = true; });

    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-pipewire-audio-capture
      obs-vaapi        # opsional: akselerasi hardware AMD
      obs-gstreamer
      obs-vkcapture
      obs-backgroundremoval
    ];
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.11"; # Did you read the comment?

}

