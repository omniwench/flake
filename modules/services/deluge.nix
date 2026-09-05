{
  flake.modules.nixos.deluge =
    {
      config,
      lib,
      ...
    }:
    {
      options.deluge-host = {
        downloadLocation = lib.mkOption {
          type = lib.types.str;
          description = "Path for completed downloads";
        };
        vpnInterface = lib.mkOption {
          type = lib.types.str;
          description = "IP of the VPN tunnel interface to bind Deluge to";
        };
      };

      config = {
        systemd.tmpfiles.rules = [
          "d ${config.deluge-host.downloadLocation} 0755 omniwench users -"
        ];

        services.deluge = {
          enable = true;
          declarative = true;
          user = "omniwench";
          group = "users";
          authFile = config.sops.secrets.deluge_auth.path;
          config = {
            download_location = config.deluge-host.downloadLocation;
            outgoing_interface = config.deluge-host.vpnInterface;
            listen_interface = config.deluge-host.vpnInterface;
            dht = false;
            upnp = false;
            natpmp = false;
            lsd = false;
          };
        };
      };
    };
}
