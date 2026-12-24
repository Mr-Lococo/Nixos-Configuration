{ pkgs, pkgs-stable, pkgs-unstable, ... }:

## My services configuration
{
  ## audio
  services.pipewire = {
     enable = true;
     alsa.enable = true;
     alsa.support32Bit = true;
     pulse.enable = true;
     wireplumber.enable = true;
  };
  ## VPNs
  services.tailscale.enable = true;

  ## flatpak
  services.flatpak.enable = true;
  systemd.services.flatpak-repo = {
    wantedBy = [ "multi-user.target" ];
    path = [ pkgs-stable.flatpak ];
    script = ''
       flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    '';
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
  };
  
  ## SSH
  services.openssh = {
    enable = true;
    settings = {
	PasswordAuthentication = false;
	KbdInteractiveAuthentication = false;
	PermitRootLogin = "no";
    };
  };

  ## Xserver
  services.xserver.videoDrivers = [ "nvidia" ];
  services.xserver.enable = true;
  services.xserver.xkb.layout = "us"; ## keyboard

  ## desktop/display manager
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;
  environment.plasma6.excludePackages = with pkgs-stable.kdePackages; [
	kate
	elisa
	gwenview
	okular
	ark
	kontact
	kmail
	ktnef
	qrca
  ];
 
}
