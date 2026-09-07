{
  flake.modules.nixos.storage-desktop =
    { ... }:
    {
      # OOM buffer only, not RAM-matched — 16GB is proportionate for 32GB physical RAM
      swapDevices = [
        {
          device = "/swap/swapfile";
          size = 16 * 1024; # 16GB
        }
      ];

      fileSystems = {
        "/swap" = {
          device = "/dev/disk/by-uuid/df319c7b-587a-4513-ba51-504cdc317d0f";
          fsType = "btrfs";
          options = [
            "subvol=@swap"
            "noatime"
          ];
        };
        "/mnt/storage" = {
          device = "/dev/disk/by-uuid/d8511e86-6a0f-4db6-b14f-4a758af22e63";
          fsType = "btrfs";
          options = [
            "compress=zstd"
            "autodefrag"
          ];
        };
        "/mnt/backup" = {
          device = "/dev/disk/by-uuid/08fe77f2-66fa-4ebb-868c-cf6284d9450f";
          fsType = "btrfs";
          options = [
            "compress=zstd"
            "autodefrag"
          ];
        };
        "/home/omniwench/Games" = {
          device = "/dev/disk/by-uuid/df319c7b-587a-4513-ba51-504cdc317d0f";
          fsType = "btrfs";
          options = [
            "subvol=@games"
            "compress=zstd"
            "noatime"
          ];
        };
        "/home/.snapshots" = {
          device = "/dev/disk/by-uuid/df319c7b-587a-4513-ba51-504cdc317d0f";
          fsType = "btrfs";
          options = [ "subvol=@home_snapshots" ];
        };
      };

      systemd.tmpfiles.rules = [
        "d /home/omniwench/Games 0755 omniwench users -"
      ];
    };
}
