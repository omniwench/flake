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
    ../../modules/security
    ../../modules/desktop
    ../../modules/hardware
    ../../modules/hardware/goxlr.nix
    ../../modules/hardware/storage/desktop.nix
    ../../modules/services/backup.nix
    ../../modules/gaming.nix

    # Not yet written - uncomment as each is created
    #		../../modules/services/vpn.nix
    #		../../modules/services/sync.nix
  ];

  networking.hostName = "ow-desktop";

  system.stateVersion = "26.05";
}
