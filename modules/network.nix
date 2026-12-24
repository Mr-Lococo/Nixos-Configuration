## my network configuration
{
  ## hostname
  networking.hostName = "nixos-pc";

  ## networkmanager
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.powersave = false;

  ## firewall:
  networking.firewall.enable = true;
  networking.firewall.allowedTCPPorts = [ 2222 ];   
  networking.firewall.trustedInterfaces = [ "tailscale0" ];
}
