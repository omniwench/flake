{
  flake.modules.nixos.graphics-desktop =
    { pkgs, ... }:
    {
      hardware.graphics = {
        enable = true;
        enable32Bit = true; # Steam/Proton
      };
      environment.systemPackages = [ pkgs.btop ];
    };
}
