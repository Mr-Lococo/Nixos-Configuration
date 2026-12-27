{ pkgs-stable, pkgs-unstable, ... }:
## my Users configuration
{
  users.users."lococo" = {
     isNormalUser = true;
     createHome = true;
     description = "Mr-Lococo";
     extraGroups = ["networkmanager" "wheel" "libvirtd" "kvm" ];
     shell = pkgs-unstable.zsh;
     
  };
}
