{ config, pkgs, ... }:
{
  # KDE Plasma Desktop Environment
  services.desktopManager.plasma6.enable = true;
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  # Keyring
  security.pam.services.sddm.enableGnomeKeyring = true;

  # Low-level System Packages
  environment.systemPackages = with pkgs; [
    dconf
    udisks2
    gvfs
  ];
  programs.dconf.enable = true;
  services.udisks2.enable = true;

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  imports = [
    ./niri.nix
    ./portals.nix
    ./audio.nix
    ./bluetooth.nix
  ];
}
