{
  flake.modules.nixos.maintenance =
    { ... }:
    {
      services.fwupd.enable = true;
      services.fstrim.enable = true;
    };
}
