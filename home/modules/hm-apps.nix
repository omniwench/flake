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
    bitwarden-desktop
    qbittorrent
    tmux
    nil
    restic
  ];
  programs.vesktop = {
    enable = true;
    vencord.settings = {
      autoUpdate = true;
      autoUpdateNotification = true;
    };
  };
}
