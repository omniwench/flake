{ config, pkgs, ... }:
{
  home.packages = [ pkgs.nil ];

  programs.helix = {
    enable = true;
    settings = {
      theme = "catppuccin_mocha";
      editor = {
        line-number = "relative";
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
