{
  fileSystems."/mnt/HDD" = {
    device = "/dev/disk/by-uuid/e93be2d5-1b43-47-47-a673-22dd2fd3d180";
    fsType = "ext4";
    options = [
      "users"
      "nofail"
      "exec"
      "x-systemd.device-timeout=5s"
    ];
  };
}