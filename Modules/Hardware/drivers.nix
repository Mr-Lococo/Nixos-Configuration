{
  hardware.enableRedistributableFirmware = true;

  ## Graphics support
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    open = true;
    ## stable version
    branch = "stable";
    ## wayland compatibility
    modesettings.enable = true;

    ## nvidia utility
    nvidiaSettings = true;
  };
}