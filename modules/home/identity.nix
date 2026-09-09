{
  flake.modules.homeManager.identity =
    { config, ... }:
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
          gc = "nh clean all --keep-since 14d --keep 10";
          rebuild = "sudo snapper -c root create --description 'pre-rebuild' && nh os switch";
          nixcd = "cd /home/omniwench/flake";
          study = "cd ~/Documents/Learning && pi";
        };
        initContent = "fastfetch";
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
