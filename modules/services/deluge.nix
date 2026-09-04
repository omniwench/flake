{
  flake.modules.nixos.deluge =
    { config, ... }:
    {
      services.deluge = {
        enable = true;
        declarative = true;
        user = "omniwench";
        group = "users";
        authFile = config.sops.secrets.deluge_auth.path;

        config = {
          download_location = "/mnt/storage/Media/TBD";
          outgoing_interface = "172.22.210.174";
          listen_interface = "172.22.210.174";
          dht = false;
          upnp = false;
          natpmp = false;
          lsd = false;
        };
      };

      systemd.tmpfiles.rules = [
        "d /mnt/storage/Media/TBD 0755 omniwench users -"
      ];
    };
}
