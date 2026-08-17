{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:
{
  imports = [
    ./modules/hm-desktop.nix
    ./modules/hm-browser.nix
    ./modules/hm-apps.nix
    #./modules/hm-gaming.nix
    #./modules/hm-streaming.nix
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
  # Starship configuration
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = { };
  };

  # Helix Editor Config
  programs.helix = {
    enable = true;
    settings = {
      theme = "catppuccin_mocha"; # confirm exact name via `hx --health` themes list once installed, or `nixos-33-hex`/etc alternatives
      editor = {
        line-number = "relative";
        cursorline = true;
        indent-guides.render = true;
      };
    };

    languages.language = [
      {
        name = "nix";
        auto-format = true;
        language-servers = [ "nil" ];
      }
    ];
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
