## My boot configuration
{
  ## bootloaders
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 10; ## seconds

  ## wifi adapter
  boot.extraModprobeConfig = ''
  	options rtl8821ae aspm=0 fwlps=0 ips=0 msi=0
  '';  
}
