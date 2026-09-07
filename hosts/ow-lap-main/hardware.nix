{
  flake.modules.nixos.ow-lap-main-hardware =
    { lib, ... }:
    {
      # PLACEHOLDER — replace entirely with output from `nixos-generate-config`
      # run on the actual SFX14-41G-R9AH. Do not hand-copy desktop's UUIDs.
      # This stub exists only so the flake evaluates; it is not a real config.
      fileSystems."/" = {
        device = "/dev/disk/by-uuid/00000000-0000-0000-0000-000000000000";
        fsType = "ext4";
      };

      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    };
}
