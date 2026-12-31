{ ... }:
{
  programs.steam = {
    enable = true;

    ## input compatibility wayland
    extest.enable = true;

    ## proton
    protontricks.enable = true;  
  };
}