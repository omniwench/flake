{ ... }:
{
  # Power button behavior
  services.logind.settings.Login.HandlePowerKey = "poweroff";

  # NixOS's stock power management tool (suspend/resume infrastructure,
  # distinct from hardware.nvidia.powerManagement)
  powerManagement.enable = true;

  # Exposes battery/power info to userspace tools (useful even on desktop
  # for peripherals like wireless mice/keyboards reporting battery level)
  services.upower.enable = true;
}
