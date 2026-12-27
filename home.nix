{ config, pkgs-stable, pkgs-unstable, ... }:

{
  home.username = "lococo";
  home.homeDirectory = "/home/lococo";

  home.stateVersion = "26.11";
  home.sessionVariables = {SSH_AUTH_SOCK = "/run/user/1000/ssh-agent"; };

  ## installing user packages
  home.packages = [
	pkgs-unstable.fastfetch
	pkgs-stable.prismlauncher
	pkgs-unstable.discord
	pkgs-unstable.iosevka	
	pkgs-unstable.uv
	pkgs-unstable.rustup
	pkgs-unstable.clang
	pkgs-unstable.python314
	pkgs-unstable.python3Packages.pip
	pkgs-unstable.cmake
	pkgs-unstable.ninja
	pkgs-unstable.pkg-config
	pkgs-unstable.conan
	pkgs-unstable.vcpkg
	pkgs-stable.photocraft
	pkgs-stable.filmcraft

  ];
  ## services user
  services.ssh-agent.enable = true;

  ## programs user
  programs.firefox.enable = true;
  programs.obs-studio.enable = true;
  programs.starship = {
    enable = true;
    settings = {
    	add_newline = true;
	
	format = ''[┌──](bold blue)$username$hostname[-](bold blue)$directory$git_branch$git_status
[└─](bold blue)[($nix_shell$python$rust$c)](bold blue)$character'';
	
	username = {
		show_always = true;
		style_user = "bold white";
		format = "[$user]($style)";
	};

	hostname = {
		ssh_only = false;
		style = "bold white";
		format = "[@$hostname]($style)";
	};

	directory = {
		style = "bold blue";
		format = "[$path]($style)";
		truncation_length = 3;
		truncate_to_repo = false;
	};

	git_branch = {
		style = "green";
		format = "[#$branch$symbol]($style)";
	};

	git_status = {
		style = "red";
		format = "[-$all_status$ahead_behind-]($style)";
	};
	
	c = {
		symbol = "⚙️";
	};

	character = {
		success_symbol = "[->](bold blue)";
		error_symbol = "[->](bold red)";
	};
      
    };
  };
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;

    history = {
      size = 10000;
      save = 10000;
      share = true;
      ignoreAllDups = true;
    };

    shellAliases = {
	## python
	mkvenv = "python3 -m venv .venv";
	onvenv = "source .venv/bin/activate";
	offvenv = "deactivate";
	## system rebuild and test
	switch-build = "sudo nixos-rebuild switch --flake /etc/nixos#nixos-pc";
	test-build = "sudo nixos-rebuild test --flake /etc/nixos#nixos-pc";
	## clean system
	clean-os = "sudo nix-collect-garbage --delete-older-than 14d && sudo nix-store --optimise";
	clean-os-full = "sudo nix-collect-garbage -d && sudo nix-store --optimise"; ## deletes all generations.
	## inspect system
	nix-size = "sudo nix path-info -Sh /run/current-system";
	nix-generations = "sudo nix-env --list-generations --profile /nix/var/nix/profiles/system";

    };
    initContent = ''
        setopt AUTO_CD
	setopt AUTO_PUSHD
	setopt HIST_IGNORE_SPACE
	bindkey -e
    '';
  };
  programs.vscode.enable = true;
  programs.ssh = {
  	enable = true;
	enableDefaultConfig = false;
	settings."github.com" = {
		HostName = "github.com";
		User = "git";
		IdentityFile = "~/.ssh/id_ed25519";
	};
  };
  programs.git = {
	enable = true;
	settings = {
	  user = {
	    name = "Mr-Lococo";
	    email = "262444230+Mr-Lococo@users.noreply.github.com";
	  };
	init.defaultBranch = "main";
	push.autoSetupRemote = true;
	pull.rebase = true;
	core.editor = "nvim";
	};
  };
  programs.neovim = {
    enable = true;
    
    plugins = with pkgs-stable.vimPlugins; [
	nvim-treesitter
	telescope-nvim
	plenary-nvim
	lualine-nvim
    ];

    initLua = ''
    	vim.opt.number = true
	vim.opt.relativenumber = true
	vim.opt.cursorline = true
	vim.opt.termguicolors = true
	vim.opt.signcolumn = "yes"
	vim.opt.wrap =  false
	vim.opt.tabstop = 2
	vim.opt.shiftwidth = 2
	vim.opt.expandtab = true
	vim.opt.numberwidth = 3
	vim.opt.laststatus = 3
	vim.opt.background = "dark"
	vim.api.nvim_set_hl(0, "Normal", {
		fg = "#E8E8E3",
		bg = "#101010",
	})
	vim.api.nvim_set_hl(0, "Comment", {
		fg = "#666666",
		italic = true,
	})
	vim.api.nvim_set_hl(0, "LineMr", {
		fg = "#555555",
	})
	vim.api.nvim_set_hl(0, "CursorLineNr", {
		fg = "#FFFFFF",
		bold = true,
	})
	vim.api.nvim_set_hl(0, "Visual", {
		bg = "#333333",
	})

    '';
  };
  programs.kitty = {
    enable = true;
    font = {
      name = "Iosevka";
      size = 12;
    };
    settings = {
      extraConfig = ''
      	  shell ${pkgs-unstable.zsh}/bin/zsh
          map ctrl+c copy_or_interrupt
	  map ctrl+v paste_from_clipboard
      '';

      background = "#101010";
      foreground = "#E8E8E3";
      cursor = "#ffffff";

      selection_background = "#E8E8E3";
      selection_foreground = "#101010";

      background_opacity = 0.90;
      background_blur = 10;
      dynamic_background_opacity = "yes";
      window_padding_width = 12;
      window_border_width = 1;

      draw_minimal_borders = "yes";

      cursor_shape = "beam";
      cursor_blink_interval = 0;

      enable_audio_bell = false;
      confirm_os_window_close = 0;

      scrollback_lines = 10000;
      tab_bar_style = "separator";
      active_tab_background = "#292929";
   };
  };
}
