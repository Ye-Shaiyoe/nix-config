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
      cp ${../assets/wallpaper_ku.mp4} $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/wallpaper_ku.mp4
      cp ${../assets/wallpaper_ku.png} $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/wallpaper_ku.png
    '';
  });

  niri-direct-session = pkgs.runCommand "niri-direct-session" {
    passthru.providedSessions = [ "niri-direct" ];
  } ''
    mkdir -p $out/share/wayland-sessions

    cat > $out/share/wayland-sessions/niri-direct.desktop <<EOF
[Desktop Entry]
Name=Niri (direct)
Comment=Start Niri directly
Exec=${pkgs.niri}/bin/niri --session
Type=Application
DesktopNames=niri
EOF
  '';
in
{
  # KDE Plasma 6, Niri & DriftWM Wayland compositors
  services.desktopManager.plasma6.enable = true;
  programs.niri.enable = true;
  programs.driftwm.enable = true;
  programs.dux-shell.enable = false;
  programs.gpu-screen-recorder.enable = true;

  # Register Niri's systemd user units
  systemd.packages = [
    config.programs.niri.package
  ];

  # Recommended Niri PATH integration on NixOS
  systemd.user.services.niri.enableDefaultPath = false;

  services.displayManager.sessionPackages = [
    niri-direct-session
  ];

  environment.sessionVariables = {
    XDG_CURRENT_DESKTOP = "niri";
  };

  # SDDM Display Manager
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "sddm-astronaut-theme";
    extraPackages = with pkgs; [
      kdePackages.qtmultimedia # wajib buat background video
      kdePackages.qtsvg # dipakai theme
      kdePackages.qtvirtualkeyboard # buat keyboard virtual
    ];
  };

  systemd.services.display-manager.environment.QML2_IMPORT_PATH =
    lib.concatStringsSep ":" [
      "${pkgs.kdePackages.qtmultimedia}/lib/qt-6/qml"
      "${pkgs.kdePackages.qtsvg}/lib/qt-6/qml"
      "${pkgs.kdePackages.qtvirtualkeyboard}/lib/qt-6/qml"
    ];

  services.displayManager.defaultSession = "plasma";

  # XDG Portal
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome
      xdg-desktop-portal-gtk
    ];
    config.niri = {
      default = [ "gnome" "gtk" ];
      "org.freedesktop.impl.portal.ScreenCast" = [ "gnome" ];
      "org.freedesktop.impl.portal.Screenshot" = [ "gnome" ];
    };
  };

  # Intel graphics
  hardware.graphics.enable = true;

  environment.systemPackages = [
    sddm-astronaut
  ];
}
