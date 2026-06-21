{ pkgs, ... }:
{
  # System-wide packages available to all users
  environment.systemPackages = with pkgs; [
    ffmpeg
    libaacs
    _1password-cli
    helix
    zoxide
    fish
    git
    starship
    eza
    lazygit
    gh
  ];

  # User-specific packages managed by Home Manager
  # home.packages = with pkgs; [
  # Add any user-specific packages here
  # ];

  # Fonts
  fonts.packages = with pkgs; [ nerd-fonts.monaspace ];

  # Homebrew packages
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      cleanup = "uninstall";
      upgrade = true;
    };
    casks = [
      "utm"
      "hammerspoon"
      "docker"
      "ghostty"
      "1password"
      "keybase"
      "microsoft-teams"
      "firefox@developer-edition"
      "tailscale"
      "vlc"
      # "microsoft-edge"
    ];
    masApps = {
      # "Xcode" = 497799835;
    };
  };
}
