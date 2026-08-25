{ inputs, pkgs, ... }:
{
  imports = [ inputs.noctalia-greeter.nixosModules.default ];

  programs.noctalia-greeter = {
    enable = true;
    settings = {
      cursor = {
        theme = "phinger-cursors-dark";
        size = 24;
        path = "${pkgs.phinger-cursors}/share/icons";
      };
      keyboard.layout = "us";
    };
  };
}
