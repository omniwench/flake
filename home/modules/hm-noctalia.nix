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

  programs.noctalia = {
    enable = true;
  };
}
