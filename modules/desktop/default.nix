{
  config,
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    inputs.silentSDDM.nixosModules.default
    ./niri.nix
    ./greeter.nix
    ./portals.nix
    ./audio.nix
    ./bluetooth.nix
  ];

  # Keyring
  security.polkit.enable = true;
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
}
