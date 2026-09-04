{
  flake.modules.nixos.secrets =
    { ... }:
    {
      sops = {
        defaultSopsFile = ../../secrets/secrets.yaml;
        age.keyFile = "/var/lib/sops-nix/age/keys.txt";
        secrets.omniwench_password_hash = {
          neededForUsers = true;
        };
        secrets.restic_backup_key = {
          owner = "omniwench";
        };
        secrets.deluge_auth = {
          owner = "omniwench";
          mode = "0600";
          restartUnits = [ "deluged.service" ];
        };
      };
    };
}
