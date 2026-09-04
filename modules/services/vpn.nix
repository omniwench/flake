{
  flake.modules.nixos.vpn =
    { pkgs, ... }:
    {
      services.ivpn.enable = true;

      environment.systemPackages = [
        pkgs.ivpn
      ];
    };
}
