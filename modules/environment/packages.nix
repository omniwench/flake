{
  flake.modules.nixos.packages =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        pciutils
        usbutils
      ];
      programs.xfconf.enable = true;
    };
}
