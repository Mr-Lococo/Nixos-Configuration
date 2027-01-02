{ pkgs-stable, pkgs-unstable, lib, hardware-config, ... }:

{
  nixpkgs.config.allowUnfree = true;

  imports = [
    (hardware-config.outPath + "/hardware-configuration.nix")
    ./Modules/System/boot.nix
    ./Modules/System/desktop.nix
    ./Modules/System/locale.nix
    ./Modules/System/network.nix
    ./Modules/System/nix.nix
    ./Modules/System/security.nix
    ./Modules/System/users.nix
    ./Modules/Hardware/drivers.nix
    ./Modules/Hardware/storage.nix
    ./Modules/Services/audio.nix
    ./Modules/Services/flatpak.nix
    ./Modules/Services/openssh.nix
    ./Modules/Services/tailscale.nix
    ./Modules/Development/docker.nix
    ./Modules/Development/virtualisation.nix
    ./Modules/Gameing/steam.nix
  ];
}
