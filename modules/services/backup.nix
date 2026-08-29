{
  flake.modules.nixos.backup =
    { ... }:
    {
      services.restic.backups.local = {
        repository = "/mnt/backup/restic-repo";
        passwordFile = "/home/omniwench/.secrets/restic-key";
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
