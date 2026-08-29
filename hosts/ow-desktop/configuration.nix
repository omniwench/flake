{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix

    # Not yet written - uncomment as each is created
    #		../../modules/services/sync.nix
  ];

  networking.hostName = "ow-desktop";

  system.stateVersion = "26.05";
}
