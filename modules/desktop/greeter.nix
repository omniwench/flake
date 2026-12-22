{
  flake.modules.nixos.greeter =
    {
      config,
      lib,
      inputs,
      pkgs,
      ...
    }:
    {
      imports = [ inputs.noctalia-greeter.nixosModules.default ];

      options.greeterOutput = lib.mkOption {
        type = lib.types.str;
        default = "DP-2";
        description = "Monitor used by the Noctalia greeter.";
      };

      config = {
        programs.noctalia-greeter = {
          enable = true;
          settings = {
            output.name = config.greeterOutput;

            cursor = {
              theme = "phinger-cursors-dark";
              size = 24;
              path = "${pkgs.phinger-cursors}/share/icons";
            };

            appearance.hide_logo = true;
            keyboard.layout = "us";
          };
        };
      };
    };
}
