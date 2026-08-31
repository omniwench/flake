{
  flake.modules.nixos.packages =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        pciutils
        usbutils
        libinput
      ];
      programs.xfconf.enable = true;
    };
}
