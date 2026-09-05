{
  flake.modules.homeManager.identity =
    { config, pkgs, ... }:
    {
      home.username = "omniwench";
      home.homeDirectory = "/home/omniwench";
      home.stateVersion = "26.05";

      programs.home-manager.enable = true;
      programs.bash.enable = true;

      programs.git = {
        enable = true;
        # userName = "";
        # userEmail = "";
      };

      programs.zsh = {
        enable = true;
        shellAliases = {
          gc = "sudo nix-collect-garbage -d";
          rebuild = "sudo snapper -c root create --description 'pre-rebuild' && sudo nixos-rebuild switch --flake .#$(hostname)";
          nixcd = "cd /home/omniwench/nixos-dotfiles";
        };
      };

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
    };
}
