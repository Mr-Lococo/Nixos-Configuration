{ config, pkgs-unstable, ... }:
{
  ## docker engine
  virtualisation.docker = {
    enable = true;
    enableOnBoot = true;

    ## automatic cleanup 
    autoPrune = {
      enable = true;
      dates = "weekly";
    };
  };

  ## GPU passthrough
  hardware.nvidia-container-toolkit.enable = true;
  virtualisation.docker.daemon.settings.features.cdi = true;

  environment.systemPackages = with pkgs-unstable; [
    docker-compose
    docker-buildx
  ];
}