{ ... }:
{
  programs.git = {
    enable = true;

    ## identity
    settings = {
      user = {
        name = "Mr-LoCOCO";
        email = "";
      };
    

      extraConfig = {
        init.defaultBranch = "main";
        pull.rebase = false;
        push.autoSetupRemote = true;
        fetch.prune = true;

        core = {
          editor = "nano";
          autocrlf = "input";
        };

        color.ui = "auto";
      };
    };

    ignores = [
      ".DS_Store"
      "*.swp"
      "*.swo"
      "*~"
      ".direnv"
      "result"
    ];
  };
}