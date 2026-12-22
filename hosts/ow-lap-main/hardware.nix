{
  flake.modules.nixos.ow-lap-main-hardware =
    { ... }:
    {
      boot.initrd.availableKernelModules = [
        "nvme"
        "xhci_pci"
        "ahci"
        "usb_storage"
        "sd_mod"
      ];

      boot.kernelModules = [ "kvm-amd" ];

      fileSystems."/" = {
        device = "/dev/disk/by-uuid/4a518c7d-6735-41f0-8520-dffaab504936";
        fsType = "btrfs";
        options = [
          "subvol=@"
          "compress=zstd"
          "noatime"
        ];
      };

      fileSystems."/home" = {
        device = "/dev/disk/by-uuid/4a518c7d-6735-41f0-8520-dffaab504936";
        fsType = "btrfs";
        options = [
          "subvol=@home"
          "compress=zstd"
          "noatime"
        ];
      };

      fileSystems."/nix" = {
        device = "/dev/disk/by-uuid/4a518c7d-6735-41f0-8520-dffaab504936";
        fsType = "btrfs";
        options = [
          "subvol=@nix"
          "compress=zstd"
          "noatime"
        ];
      };

      fileSystems."/.snapshots" = {
        device = "/dev/disk/by-uuid/4a518c7d-6735-41f0-8520-dffaab504936";
        fsType = "btrfs";
        options = [
          "subvol=@snapshots"
          "compress=zstd"
          "noatime"
        ];
      };

      fileSystems."/home/omniwench/Games" = {
        device = "/dev/disk/by-uuid/4a518c7d-6735-41f0-8520-dffaab504936";
        fsType = "btrfs";
        options = [
          "subvol=@games"
          "compress=zstd"
          "noatime"
        ];
      };

      fileSystems."/boot" = {
        device = "/dev/disk/by-uuid/9FAB-B22D";
        fsType = "vfat";
        options = [
          "fmask=0022"
          "dmask=0022"
        ];
      };

      hardware.cpu.amd.updateMicrocode = true;
    };
}
