{ pkgs, lib, hardware-config, ... }:

{
  ## unfree software
  nixpkgs.config.allowUnfree = true;

  ## experimental
  nix.settings.experimental-features = [
	"flakes"
	"nix-command"
  ];

  ## imports
  imports =
    [ # Include the results of the hardware scan.
      (hardware-config.outPath + "/hardware-configuration.nix")
      ./modules/network.nix
      ./modules/locale.nix
      ./modules/users.nix
      ./modules/boot.nix
      ./modules/hardware.nix
      ./modules/services.nix
      ./modules/virtualisation.nix
      ./modules/packages.nix
    ];

  system.stateVersion = "26.05"; # Did you read the comment?

}
