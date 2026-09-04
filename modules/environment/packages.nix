{
  flake.modules.nixos.packages =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        pciutils
        usbutils
        libinput
        sops
        age
      ];
      programs.xfconf.enable = true;
    };
}
