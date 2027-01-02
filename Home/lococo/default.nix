{ pkgs-unstable, pkgs-stable, username,... }:
{
  imports = [
    ./packages.nix
    ./Programs/git.nix
    ./Programs/vesktop.nix
    ./Programs/kitty.nix
    ./Programs/firefox.nix
    ./Programs/prismlauncher.nix
    ./Programs/zsh.nix
    ./Services/ssh-agent.nix
  ];

  home.stateVersion = "26.11";
}
