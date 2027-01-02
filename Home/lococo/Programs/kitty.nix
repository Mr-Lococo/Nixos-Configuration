{ pkgs-unstable, ... }:
{
  programs.kitty = {
    enable = true;

    font = {
      name = "JetBrainMono Nerd Font";
      size = 12.5;
    };
     
    settings = {
    	background = "#080808";
    	foreground = "#DCDCDC";
    	background_opacity = 0.88;
   	 background_blur = 10;

    	Window_padding_width = 16;
    	confirm_os_window_close = 0;

    	cursor = "#F2F2F2";
    	cursor_text_color = "#080808";
    	cursor_shape = "block";
    	cursor_blink_interval = 0;

    	selection_background = "#454545";
    	selection_foreground = "#FFFFFF";

    	scrollback_lines = 10000;

    	enable_audio_bell = false;
    	mouse_hide_wait = 3;

    	tab_bar_style = "separator";
    	tab_separator = " | ";
    	tab_bar_background = "#080808";

    	active_tab_foreground = "#FFFFFF";
    	active_tab_background = "#242424";

    	color0  = "#080808";
    	color1  = "#B0B0B0";
    	color2  = "#929292";
    	color3  = "#C0C0C0";
    	color4  = "#858585";
    	color5  = "#AFAFAF";
    	color6  = "#D0D0D0";
    	color7  = "#DCDCDC";

    	color8  = "#444444";
    	color9  = "#C5C5C5";
    	color10 = "#AAAAAA";
    	color11 = "#D5D5D5";
    	color12 = "#AFAFAF";
    	color13 = "#D0D0D0";
    	color14 = "#E5E5E5";
    	color15 = "#FFFFFF";
    };

  };

  home.packages = with pkgs-unstable; [
    nerd-fonts.jetbrains-mono
  ];
}
