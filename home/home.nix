{
  config,
  pkgs,
  pkgs-unstable,
  inputs,
  ...
}:
{
  imports = [
    ./modules/hm-niri.nix
    ./modules/hm-noctalia.nix

    ./modules/hm-cursor.nix
    ./modules/hm-files.nix
    ./modules/hm-launcher.nix
    ./modules/hm-polkit.nix
    ./modules/hm-clipboard.nix
    ./modules/hm-helix.nix
    ./modules/hm-terminal.nix

    ./modules/hm-browser.nix
    ./modules/hm-apps.nix
    ./modules/hm-gaming.nix
    ./modules/hm-streaming.nix

    ./modules/hm-ffxiv-dlss.nix

    # Imports from flake
    inputs.niri.homeModules.niri
    inputs.noctalia.homeModules.default
  ];

  # Home Manager Identity
  home.username = "omniwench";
  home.homeDirectory = "/home/omniwench";
  home.stateVersion = "26.05";

  # Home Manager
  programs.home-manager.enable = true;

  # User Wide Configuration
  programs.git = {
    enable = true;
    # userName = "";
    # userEmail = "";
  };

  programs.bash.enable = true;

  programs.zsh = {
    enable = true;
    shellAliases = {
      gc = "sudo nix-collect-garbage -d";
      rebuild = "sudo snapper -c root create --description 'pre-rebuild' && sudo nixos-rebuild switch --flake .#$(hostname)";
      nixcd = "cd /home/omniwench/nixos-dotfiles";
    };
  };

  # XDG user directories
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    desktop = "${config.home.homeDirectory}/Desktop";
    documents = "${config.home.homeDirectory}/Documents";
    download = "${config.home.homeDirectory}/Downloads";
    music = "${config.home.homeDirectory}/Music";
    pictures = "${config.home.homeDirectory}/Pictures";
    videos = "${config.home.homeDirectory}/Videos";
  };

  # Secrets
  # sops.age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
}
