{ pkgs-unstable, ... }:
{
  services.flatpak.enable = true;
  
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs-unstable.kdePackages.xdg-desktop-portal-kde
    ];
  };
}
