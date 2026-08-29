{
  flake.modules.homeManager.noctalia =
    {
      pkgs,
      inputs,
      config,
      ...
    }:
    {
      imports = [ inputs.noctalia.homeModules.default ];

      xdg.configFile."noctalia/palettes/Asiimov.json".source = ./assets/Asiimov.json;
      xdg.dataFile."noctalia-assets/nixos-logo.svg".source = ./assets/nixos-logo.svg;

      programs.noctalia = {
        enable = true;
        systemd.enable = true;
        settings = {
          theme = {
            mode = "dark";
            source = "custom";
            custom_palette = "Asiimov";
          };
          osd.kinds = {
            lock_keys = false;
            privacy = false;
            media = false;
          };
          widget.launcher = {
            custom_image = "${config.home.homeDirectory}/.local/share/noctalia-assets/nixos-logo.svg";
            custom_image_colorize = false;
            color = "primary";
          };
          shell.launch_apps_as_systemd_services = true;
        };
      };
    };
}
