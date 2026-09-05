{
  flake.modules.homeManager.niri =
    { pkgs, inputs, ... }:
    {
      imports = [ inputs.niri.homeModules.niri ];

      home.file.".config/keymap.xkb".source = ./assets/keymap.xkb;

      programs.niri.package = pkgs.niri;
      programs.niri.config = builtins.readFile ./assets/niri.kdl;
    };
}
