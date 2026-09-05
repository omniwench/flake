{
  flake.modules.nixos.network =
    { ... }:
    {
      networking.networkmanager.enable = true;
      networking.firewall = {
        enable = true;
      };

      # Intel AX201 requires this firmware blob or the wlan interface
      # silently never comes up (no rfkill/NM error either).
      hardware.enableRedistributableFirmware = true;
    };
}
