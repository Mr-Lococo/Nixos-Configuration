{ config, pkgs-stable, lib, ... }:
{
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs-stable.qemu_kvm;
      swtpm.enable = true;
    };
  };

  programs.virt-manager.enable  = true;
  virtualisation.spiceUSBRedirection.enable = true;
}