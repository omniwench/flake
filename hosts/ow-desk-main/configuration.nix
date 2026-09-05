{
  flake.modules.nixos.ow-desk-main-configuration =
    { ... }:
    {
      networking.hostName = "ow-desk-main";
      system.stateVersion = "26.05";
      deluge-host = {
        downloadLocation = "/mnt/storage/Media/TBD";
        vpnInterface = "172.22.210.174";
      };
    };
}
