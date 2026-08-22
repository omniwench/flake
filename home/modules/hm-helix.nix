{ config, pkgs, ... }:
{
  home.packages = [ pkgs.nil ];

  programs.helix = {
    enable = true;
    settings = {
      theme = "ashen";
      editor = {
        line-number = "absolute";
        cursorline = true;
        indent-guides.render = true;
      };
    };

    languages = {
      language = [
        {
          name = "nix";
          auto-format = true;
          language-servers = [ "nil" ];
        }
      ];

      language-server.nil = {
        command = "nil";
      };
    };
  };
}
