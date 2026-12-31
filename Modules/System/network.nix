{ pkgs-stable, ... }:
{
  ## hostname
  networking.hostName = "nixos-pc";
  
  ## NetworkManager
  networking = {
    networkmanager.enable = true;

    firewall ={
      enable = true;
      allowPing = false;
      ## allowed Ports
      #allowedTCPPorts = [ 22 ];
    };
  };

  ## DNS
  services.resolved.enable = true;

  ## network utilities
  environment.systemPackages  = with pkgs-stable; [
    wget
    curl
    dnsutils
    inetutils
    iproute2
    nmap
    traceroute
    mtr
    tcpdump
    whois
  ];

}