{ pkgs, inputs, ... }:
{
  imports = [ inputs.noctalia.homeModules.default ];

  xdg.configFile."noctalia/palettes/MonoGold.json".source = ../files/noctalia/MonoGold.json;

  programs.noctalia = {
    enable = true;
    settings = {
      theme = {
        mode = "dark";
        source = "custom";
        custom_palette = "MonoGold";
      };
    };
  };
}
