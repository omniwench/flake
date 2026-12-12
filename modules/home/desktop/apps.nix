{
  flake.modules.homeManager.apps =
    { pkgs, inputs, ... }:
    let
      unstable = import inputs.nixpkgs-unstable {
        system = pkgs.stdenv.hostPlatform.system;
        config.allowUnfree = true;
      };
    in
    {
      home.packages = with pkgs; [
        spotify
        obsidian
        qbittorrent
        (unstable.discord.override { withVencord = true; })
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

      xdg.mimeApps = {
        enable = true;
        defaultApplications = {
          "x-scheme-handler/discord" = "vesktop.desktop";
        };
      };
    };
}
