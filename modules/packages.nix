{ pkgs-stable, pkgs-unstable, ... }:

{
  ## installing packages
  environment.systemPackages = [
	pkgs-unstable.git
	pkgs-unstable.htop
	pkgs-unstable.curl
	pkgs-unstable.pipewire.jack
	pkgs-unstable.wget
	pkgs-unstable.zsh
	pkgs-unstable.discord
];
  ## system wide programs
  programs.zsh.enable = true;
}
