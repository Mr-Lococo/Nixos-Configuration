## use this for gaming or something.

{ config, pkgs-unstable, pkgs-stable, ... }:

{
  environment.variables = {
    __GL_SHADER_DISK_CACHE_SIZE = "10737418240";
    __GL_SHADER_DISK_CACHE_SKIP_CLEANUP = "1";
  };

  programs.steam = {
	enable = true;
	remotePlay.openFirewall = true;
	dedicatedServer.openFirewall = true;
  };
 
  programs.gamemode.enable = true;

}
