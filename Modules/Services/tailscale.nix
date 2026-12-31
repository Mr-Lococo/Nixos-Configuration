{ config, pkgs-stable, pkgs-unstable, ... }:
{
  ## tailscale VPN
  services.tailscale = {
    enable = true;
  };
  
  ## tailscale CLI
  environment.systemPackages = with pkgs-unstable; [
    tailscale
  ];
}