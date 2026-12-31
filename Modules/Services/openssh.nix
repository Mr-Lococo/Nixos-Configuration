{ config, pkgs-stable, pkgs-unstable, ... }:
{
  programs.ssh = {
    startAgent = true;

    extraConfig = ''
      serverAliveInterval 60
      ServerAliveCountMax 3
      AddKeysToAgent yes
    '';
  };

  environment.systemPackages = with pkgs-stable; [
    openssh
  ];
}