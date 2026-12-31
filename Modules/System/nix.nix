{ config, pkgs-unstable, pkgs-stable, ... }:

{
  nix = {
    ## Nix daemon settings
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      ## Binary caches
      substituters = [
        "https://cache.nixos.org/"
        "https://cache.nixos-cuda.org/"
      ];

      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "cache.nixos-cuda.org:74DUi4Ye579gUqzH4zi9L9IyiJBlDpMRn9MBN8oNan9M="
      ];

      ## Build optimization
      auto-optimise-store = true;
      max-jobs = "auto";
      cores = 0;
    };

    ## Automatic garbage collection
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };

    ## Automatic store optimization
    optimise = {
      automatic = true;
      dates = [ "weekly" ];
    };
  };
}