{
  flake.modules.nixos.power =
    { ... }:
    {
      services.logind.settings.Login.HandlePowerKey = "poweroff";
      powerManagement.enable = true;
      services.upower.enable = true;
    };
}
