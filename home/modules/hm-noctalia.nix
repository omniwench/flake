{ pkgs, ... }:
{
  home.packages = [
    pkgs.noctalia-qs
    pkgs.noctalia-shell
    pkgs.kdePackages.kirigami
  ];

  home.sessionVariables = {
    QML2_IMPORT_PATH = "${pkgs.kdePackages.kirigami}/lib/qt-6/qml";
  };

  xdg.configFile."quickshell/noctalia-shell".source = "${pkgs.noctalia-shell}/share/noctalia-shell";

  # Custom grayscale + gold palette, matching Starship/Ghostty
  xdg.configFile."noctalia/colorschemes/MonoGold/MonoGold.json".source =
    ../files/noctalia/MonoGold.json;

  programs.noctalia = {
    enable = true;
    settings = {
      colorSchemes = {
        darkMode = true;
        useWallpaperColors = false;
        predefinedScheme = "MonoGold";
      };
      ui = {
        fontDefault = "Inter";
      };
    };
  };
}
