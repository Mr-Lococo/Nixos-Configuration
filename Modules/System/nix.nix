{ config, pkgs-unstable, pkgs-stable, ... }:
{
  nix = {
    ## experimental Features
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      ## binary caches
      substituters = [
        "https://cache.nixos.org/"
        "https://cache.nixos-cuda.org/"
      ];

      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "cache.nixos-cuda.org:74DUi4Ye579gUqzH4zi9L9IyiJBlDpMRn9MBN8oNan9M="
      ];

      ## build optimization
      auto-optimise-store = true;

      ## allow multiple builds
      max-jobs = "auto";
      cores = 0;

      ## automatic garbage collection
      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-then 14d";
      };

      ## automatic store optimization
      optimise = {
        automatic = true;
        dates = [ "weekly" ];
      };
    };
  };
};