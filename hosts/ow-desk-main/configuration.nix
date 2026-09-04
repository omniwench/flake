{
  flake.modules.nixos.ow-desk-main-configuration =
    {
      config,
      pkgs,
      ...
    }:
    {
      imports = [
        # Not yet written - uncomment as each is created
        #           ../../modules/services/sync.nix
      ];

      networking.hostName = "ow-desk-main";
      system.stateVersion = "26.05";
    };
}
