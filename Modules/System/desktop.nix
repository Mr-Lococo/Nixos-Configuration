{ pkgs-stable, ... }:
{
  services.desktopManager.plasma6.enable = true;

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  environment.plasma6.excludePackages = with pkgs-stable.kdePackages; [
    elisa
    gwenview
    okular
    kate
    khelpcenter
    konsole
    plasma-browser-integration
    plasma-workspace-wallpapers
    ark
    dolphin-plugins
    kdenetwork-filesharing
    krdp
    plasma-keyboard
  ];

  programs.kde-pim.enable = false;
}