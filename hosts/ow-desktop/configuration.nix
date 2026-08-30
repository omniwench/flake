{
  flake.modules.nixos.ow-desktop-configuration =
    {
      config,
      pkgs,
      pkgs-unstable,
      ...
    }:
    {
      imports = [
        # Not yet written - uncomment as each is created
        #           ../../modules/services/sync.nix
      ];

      networking.hostName = "ow-desktop";
      system.stateVersion = "26.05";
    };
}
