{
  flake.modules.nixos.apparmor =
    { pkgs, ... }:
    {
      security.apparmor = {
        enable = true;
        packages = [ pkgs.apparmor-profiles ];
      };
      boot.kernelParams = [ "lsm=landlock,yama,bpf,apparmor" ];
    };
}
