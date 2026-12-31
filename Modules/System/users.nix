{ pkgs-unstable, ... }:
{
  users.users.lococo = {
    isNormalUser = true;
    description = "Mr-LoCOCO";
    home = "/home/lococo";

    extraGroups = [
      "networkmanager"
      "wheel"
      "libvirtd"
      "kvm"
    ];

    shell = pkgs-unstable.zsh;
  };
}