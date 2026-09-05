{
  flake.modules.nixos.hardening =
    { ... }:
    {
      system.autoUpgrade = {
        enable = true;
        allowReboot = false; # no unattended reboot
      };
      services.openssh.enable = false;
      security.sudo.execWheelOnly = true;
      security.protectKernelImage = true;
      networking.nftables.enable = true;
      systemd.coredump.enable = false; # avoid writing decrypted secrets to disk
    };
}
