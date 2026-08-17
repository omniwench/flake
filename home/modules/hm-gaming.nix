{ config, pkgs, ... }:
{
  home.packages = with pkgs; [
    xivlauncher
    prismlauncher
  ];
}
