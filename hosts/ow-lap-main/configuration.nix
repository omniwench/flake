{
  flake.modules.nixos.ow-lap-main-configuration =
    { ... }:
    {
      networking.hostName = "ow-lap-main";
      system.stateVersion = "26.05";

      deluge-host = {
        downloadLocation = "/home/omniwench/Downloads/Torrents";
      };
    };
}
