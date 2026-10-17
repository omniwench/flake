{
  flake.modules.nixos.greeter =
    { inputs, pkgs, ... }:
    {
      imports = [ inputs.noctalia-greeter.nixosModules.default ];
      programs.noctalia-greeter = {
        enable = true;
        settings = {
          output = {
            name = "DP-2";
          };
          cursor = {
            theme = "phinger-cursors-dark";
            size = 24;
            path = "${pkgs.phinger-cursors}/share/icons";
          };
          appearance = {
            hide_logo = true;
          };
          keyboard.layout = "us";
        };
      };
    };
}
