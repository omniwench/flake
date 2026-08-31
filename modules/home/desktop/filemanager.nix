{
  flake.modules.homeManager.filemanager =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        thunar
        thunar-volman
        thunar-archive-plugin
        tumbler
      ];

      gtk = {
        enable = true;
        theme = {
          name = "Adwaita-dark";
          package = pkgs.gnome-themes-extra;
        };
        iconTheme = {
          name = "Adwaita";
          package = pkgs.adwaita-icon-theme;
        };
      };
    };
}
