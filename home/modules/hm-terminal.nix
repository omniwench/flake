{ config, pkgs, ... }:
{
  programs.ghostty = {
    enable = true;
    settings = {
      theme = "Desert";
      font-family = "FiraCode Nerd Font";
      font-size = 12;
      background-opacity = 0.80;
      background-blur = true;
    };
  };
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = { };
  };
}
