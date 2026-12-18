{ lib, pkgs, ... }:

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
in
{
  # KDE Plasma 6 & Niri Wayland compositor
  services.desktopManager.plasma6.enable = true;
  programs.niri.enable = true;
  programs.dux-shell.enable = false;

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

  # Intel graphics
  hardware.graphics.enable = true;

  environment.systemPackages = [
    sddm-astronaut
  ];
}
