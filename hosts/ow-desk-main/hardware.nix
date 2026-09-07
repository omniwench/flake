{
  flake.modules.nixos.ow-desk-main-hardware =
    {
      config,
      lib,
      pkgs,
      modulesPath,
      ...
    }:
    {
      imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

      boot = {
        initrd.availableKernelModules = [
          "vmd"
          "xhci_pci"
          "ahci"
          "nvme"
          "usbhid"
          "usb_storage"
          "sd_mod"
        ];
        initrd.kernelModules = [ ];
        kernelModules = [ "kvm-intel" ];
        extraModulePackages = [ ];
      };

      fileSystems = {
        "/" = {
          device = "/dev/disk/by-uuid/df319c7b-587a-4513-ba51-504cdc317d0f";
          fsType = "btrfs";
          options = [ "subvol=@" ];
        };
        "/home" = {
          device = "/dev/disk/by-uuid/df319c7b-587a-4513-ba51-504cdc317d0f";
          fsType = "btrfs";
          options = [ "subvol=@home" ];
        };
        "/nix" = {
          device = "/dev/disk/by-uuid/df319c7b-587a-4513-ba51-504cdc317d0f";
          fsType = "btrfs";
          options = [ "subvol=@nix" ];
        };
        "/.snapshots" = {
          device = "/dev/disk/by-uuid/df319c7b-587a-4513-ba51-504cdc317d0f";
          fsType = "btrfs";
          options = [ "subvol=@snapshots" ];
        };
        "/boot" = {
          device = "/dev/disk/by-uuid/9500-0616";
          fsType = "vfat";
          options = [
            "fmask=0022"
            "dmask=0022"
          ];
        };
      };

      swapDevices = [ ];

      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
      hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
    };
}
