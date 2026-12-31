{ config, pkgs-stable, pkgs-unstable, ...}:
{
  services.pulseaudio.enable = false;

  ## pipeWire
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;

    ## compatibility
    alsa = {
      enable = true;
      support32Bit = true;
    };

    pulse.enable = true;

    ## Jack
    jack.enable = true;
  };

  ## Audio utilities
  environment.systemPackages = with pkgs-unstable; [
    pavucontrol
    alsa-utils
    helvum
    easyeffects
  ];
}