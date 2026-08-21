{ config, pkgs, ... }:
{
  programs.ghostty = {
    enable = true;
    settings = {
      theme = "Catppuccin Mocha";
      font-family = "FiraCode Nerd Font";
      font-size = 12;
      background-opacity = 0.65;
      background-blur = true;
    };
  };
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = { };
  };
}
