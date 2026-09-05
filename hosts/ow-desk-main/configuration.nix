{
  flake.modules.nixos.ow-desk-main-configuration =
    { ... }:
    {
      networking.hostName = "ow-desk-main";
      system.stateVersion = "26.05";
    };
}
