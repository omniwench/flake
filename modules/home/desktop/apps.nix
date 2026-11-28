{
  flake.modules.homeManager.apps =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        spotify
        obsidian
        qbittorrent
        discord
        loupe
        libreoffice-fresh
        hunspell
        hunspellDicts.en_AU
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

      xdg.mimeApps = {
        enable = true;
        defaultApplications = {
          "x-scheme-handler/discord" = "vesktop.desktop";
        };
      };
    };
}
