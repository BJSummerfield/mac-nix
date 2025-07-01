{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting # Disable greeting
      source /Users/brian/.config/op/plugins.sh
      direnv hook fish | source
    '';
    shellAliases = {
      ls = "eza";
      lg = "lazygit";
    };
  };
}
