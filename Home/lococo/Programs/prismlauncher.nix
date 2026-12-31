{ pkgs-stable, ... }:
{
  programs.prismlauncher = {
    enable = true;
    package = pkgs-stable.prismlauncher;
    
  };
}