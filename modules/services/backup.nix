{
  flake.modules.nixos.backup =
    { config, ... }:
    {
      services.restic.backups.local = {
        repository = "/mnt/backup/restic-repo";
        passwordFile = config.sops.secrets.restic_backup_key.path;
        paths = [
          "/home/omniwench/Documents"
          "/home/omniwench/Pictures"
        ];
        initialize = true;
        timerConfig = {
          OnCalendar = "daily";
          Persistent = true;
        };
        pruneOpts = [
          "--keep-daily 7"
          "--keep-weekly 4"
          "--keep-monthly 6"
        ];
      };
    };
}
