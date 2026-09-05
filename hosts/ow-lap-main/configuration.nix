{
  flake.modules.nixos.ow-lap-main-configuration =
    { ... }:
    {
      networking.hostName = "ow-lap-main";
      system.stateVersion = "26.05";

      deluge-host = {
        downloadLocation = "/home/omniwench/Downloads/Torrents";
        vpnInterface = "0.0.0.0"; # TODO: confirm actual IVPN tunnel IP once connected
      };
    };
}
