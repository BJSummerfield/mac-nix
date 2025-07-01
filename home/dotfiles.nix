{ pkgs, ... }:
{
  home.file = {
    ".config/ghostty".source = ../dotfiles/ghostty;
    ".hammerspoon/Spoons/PaperWM.spoon" = {
      recursive = true;
      source = pkgs.fetchFromGitHub {
        owner = "mogenson";
        repo = "PaperWM.spoon";
        rev = "release";
        hash = "sha256-m8gEIeyZPQ43jj2cus+Ks1K9GqrmQMv07XR33Ppobms=";
      };
    };
    ".hammerspoon/init.lua".source = ../dotfiles/PaperWM/init.lua;
  };
}
