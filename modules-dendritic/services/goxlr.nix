{
  flake.modules.nixos.goxlr =
    { ... }:
    {
      services.goxlr-utility = {
        enable = true;
        autoStart.xdg = true;
      };
    };
}
