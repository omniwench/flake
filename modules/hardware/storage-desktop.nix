{
  flake.modules.nixos.storage-desktop =
    { ... }:
    {
      # Declaritive Swapfile
      # No swap on desktop, this is an OOM buffer only, not RAM-matched
      # 32GBof physical ram - 16gb is a proprtionate buffer, not 1:1
      swapDevices = [
        {
          device = "/swap/swapfile";
          size = 16 * 1024; # 16GB
        }
      ];

      fileSystems."/swap" = {
        device = "dev/disk/by-uuid/df319c7b-587a-4513-ba51-504cdc317d0f";
        fsType = "btrfs";
        options = [
          "subvol=@swap"
          "noatime"
        ];
      };

      # Non root storage mounts
      # UUIDsm only obtainable after post-install via `blkid` - fill in once partitioned
      fileSystems."/mnt/storage" = {
        device = "/dev/disk/by-uuid/d8511e86-6a0f-4db6-b14f-4a758af22e63";
        fsType = "btrfs";
        options = [
          "compress=zstd"
          "autodefrag"
        ];
      };

      fileSystems."/mnt/backup" = {
        device = "/dev/disk/by-uuid/08fe77f2-66fa-4ebb-868c-cf6284d9450f";
        fsType = "btrfs";
        options = [
          "compress=zstd"
          "autodefrag"
        ];
      };

      fileSystems."/home/omniwench/Games" = {
        device = "dev/disk/by-uuid/df319c7b-587a-4513-ba51-504cdc317d0f";
        fsType = "btrfs";
        options = [
          "subvol=@games"
          "compress=zstd"
          "noatime"
        ];
      };

      fileSystems."/home/.snapshots" = {
        device = "/dev/disk/by-uuid/df319c7b-587a-4513-ba51-504cdc317d0f";
        fsType = "btrfs";
        options = [ "subvol=@home_snapshots" ];
      };

      systemd.tmpfiles.rules = [
        "d /home/omniwench/Games 0755 omniwench users -"
      ];

      # Snapper Configuration
      services.snapper.configs.root = {
        SUBVOLUME = "/";
        TIMELINE_CREATE = true;
        TIMELINE_CLEANUP = true;
        TIMELINE_LIMIT_HOURLY = 5;
        TIMELINE_LIMIT_DAILY = 7;
      };

      services.snapper.configs.home = {
        SUBVOLUME = "/home";
        ALLOW_USERS = [ "omniwench" ];
        TIMELINE_CREATE = true;
        TIMELINE_CLEANUP = true;
        TIMELINE_LIMIT_HOURLY = 5;
        TIMELINE_LIMIT_DAILY = 7;
        TIMELINE_LIMIT_WEEKLY = 4;
        TIMELINE_LIMIT_MONTHLY = 3;
      };
    };
}
