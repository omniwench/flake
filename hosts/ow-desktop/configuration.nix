{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix

    ../../modules/core
    ../../modules/desktop

    # Not yet written - uncomment as each is created
    #		../../modules/services/sync.nix
  ];

  networking.hostName = "ow-desktop";

  system.stateVersion = "26.05";
}
