{
  flake.modules.nixos.network =
    { ... }:
    {
      networking.networkmanager.enable = true;
      networking.firewall = {
        enable = true;
        allowedTCPPorts = [ 22000 ];
        allowedUDPPorts = [
          22000
          21027
          49983
        ];
      };

      # Intel AX201 wifi needs the non-free iwlwifi firmware blob to create
      # a wlan interface at all — without this, the driver binds but the
      # radio never comes up (silently, no rfkill/NM error). Learned the
      # hard way on 2026-08-26.
      hardware.enableRedistributableFirmware = true;
    };
}
