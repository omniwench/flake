{
  flake.modules.nixos.deluge =
    { config, lib, ... }:
    {
      options.deluge-host = {
        downloadLocation = lib.mkOption {
          type = lib.types.str;
          description = "Path for completed downloads";
        };
      };

      config = {
        systemd.tmpfiles.rules = [
          "d ${config.deluge-host.downloadLocation} 2770 deluge downloads -"
        ];

        services.deluge = {
          enable = true;
          declarative = true;
          user = "deluge";
          group = "deluge";
          authFile = config.sops.secrets.deluge_auth.path;

          config = {
            download_location = config.deluge-host.downloadLocation;
            dht = false;
            upnp = false;
            natpmp = false;
            lsd = false;
          };
        };
      };
    };
}
