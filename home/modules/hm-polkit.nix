{ pkgs, ... }:
{
  home.packages = [
    pkgs.kdePackages.polkit-kde-agent-1
  ];
}
