{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:
{
  home.packages = with pkgs; [
    spotify
    obsidian
    qbittorrent
    tmux
    nil
    restic
    file
  ];

  xdg.desktopEntries.obsidian = {
    name = "Obsidian";
    genericName = "Knowledge Base";
    exec = "obsidian %u";
    icon = "obsidian";
    type = "Application";
    categories = [ "Office" ];
  };

  programs.vesktop = {
    enable = true;
    vencord.settings = {
      autoUpdate = true;
      autoUpdateNotification = true;
    };
  };
}
