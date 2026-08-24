{ pkgs, inputs, ... }:
{
  imports = [ inputs.noctalia.homeModules.default ];

  xdg.configFile."noctalia/palettes/Asiimov.json".source = ../files/noctalia/Asiimov.json;

  programs.noctalia = {
    enable = true;
    settings = {
      theme = {
        mode = "dark";
        source = "custom";
        custom_palette = "Asiimov";
      };
    };
  };
}
