{
  flake.modules.nixos.secrets =
    { ... }:
    {
      sops = {
        defaultSopsFile = ../../secrets/secrets.yaml;
        age.keyFile = "/home/omniwench/.config/sops/age/keys.txt";
        secrets.omniwench_password_hash = { };
        secrets.restic_backup_key = {
          owner = "omniwench";
        };
      };
    };
}
