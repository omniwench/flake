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
    ../../modules/hardware
    ../../modules/hardware/storage/ow-desktop.nix

    # Not yet written - uncomment as each is created
    #		../../modules/services/sync.nix
  ];

  networking.hostName = "ow-desktop";

  system.stateVersion = "26.05";
}
