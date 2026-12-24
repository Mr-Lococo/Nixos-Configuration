## My hardware configuration (drivers, kernel, physical storage etc)
{
  ## hardware
  hardware.enableRedistributableFirmware = true;

  ## expansion
  fileSystems."/mnt/HDD" = {
    device = "/dev/disk/by-uuid/e93be2d5-1b43-4747-a673-22dd2fd3d180";
    fsType = "ext4";
    options =[
    	"users"
	"nofail"
	"exec"
	"x-systemd.device-timeout=5s"
    ];
  };

  ## wifi adapter

  ## drivers -- nividia
  hardware.graphics = {
	enable = true;
	enable32Bit = true;
  };

  hardware.nvidia = {
	modesetting.enable = true;
	open = true;
  };

}
