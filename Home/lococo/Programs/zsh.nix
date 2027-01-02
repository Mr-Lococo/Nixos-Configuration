{ config, pkgs-stable }:
{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
 
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history = {
      size = 20000;
      save = 20000;
      share = true;
      ignoreDups = true;
      ignoreSpace = true;
      extended = true;
    };

    shellAliases = {
      mkvenv = "python3 -m venv .venv";
      onvenv = "source .venv/bin/activate";
      offvenv = "deactivate";

      cat = "bat --style=plain --paging=never";
      cd = "z";

      v = "nvim";
      vim = "nvim";

      reload = "exec zsh";
    };
    
    initContent = ''
      setopt AUTO_CD
      setopt AUTO_PUSHD
      setopt PUSHD_IGNORE_DUPS

      zstyle ':completion:*" menu select
      zstyle ':completion:*" matcher-list 'm:{a-zA-Z}={A-Za-z}'

      source ${pkgs-stable.fzf}/share/fzf/key-bindings.zsh
      source ${pkgs-stable.fzf}/share/fzf/completion.zsh

      evel "$(${pkgs-stable.zoxide}/bin/zoxide init zsh)"

      bindkey -e
    '';
  };

  home.packages = with pkgs-stable; [
  	fzf
	zoxide
	eza
	bat
  ];
}
