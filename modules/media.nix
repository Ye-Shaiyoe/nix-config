{ pkgs, ... }:

{
  # Audio (PipeWire)
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # OBS Studio
  programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-pipewire-audio-capture
      obs-vaapi
      obs-gstreamer
      obs-vkcapture
      obs-backgroundremoval
    ];
  };
}
