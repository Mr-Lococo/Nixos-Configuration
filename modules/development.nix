## i use this for development :)
{ config, pkgs-unstable, pkgs-stable, ... }:

{
 ## Docker
 virtualisation.docker.enable = true;
 users.users.lococo.extraGroups = [ "docker" ];
}
