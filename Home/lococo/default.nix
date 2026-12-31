{ pkgs-unstable, pkgs-stable, username,... }:
{
  imports = [
    ./packages.nix
    ./Programs/git.nix
    ./Programs/vesktop.nix
    ./Services/ssh-agent.nix
  ];

  home = {
    username = "${username}";
    homeDirectory = "/home/${username}";
    stateVersion = "26.11";
  };
}