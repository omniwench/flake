{
  flake.modules.homeManager.niri =
    {
      pkgs,
      inputs,
      config,
      lib,
      ...
    }:
    let
      cfg = config.niri-host;
    in
    {
      imports = [ inputs.niri.homeModules.niri ];

      options.niri-host.outputsFile = lib.mkOption {
        type = lib.types.path;
        description = "Path to host-specific niri outputs/workspace-rules KDL file";
      };

      config = {
        home.file.".config/keymap.xkb".source = ./assets/keymap.xkb;

        programs.niri.package = pkgs.niri;
        programs.niri.config =
          builtins.readFile ./assets/niri-shared.kdl + "\n" + builtins.readFile cfg.outputsFile;
      };
    };
}
