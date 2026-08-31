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
      };
    };
}
