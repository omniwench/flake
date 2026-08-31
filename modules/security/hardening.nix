{
  flake.modules.nixos.hardening =
    { ... }:
    {
      # Automatic Security Updates
      system.autoUpgrade = {
        enable = true;
        allowReboot = false; # no unattended reboot
      };

      # Deny SSH by default
      services.openssh.enable = false;

      # Restrict sudo to users in the wheel group explicitly
      security.sudo.execWheelOnly = true;

      # Prevent loading kernel images/modules from world-writable locations,
      # harden against kexec-based attacks
      security.protectKernelImage = true;

      # Use the modern nftables firewall backend instead of legacy iptables
      networking.nftables.enable = true;

      # Disable core dumps — prevents process memory (which may contain
      # secrets decrypted at runtime, e.g. via sops) from being written to disk
      systemd.coredump.enable = false;
    };
}
