{
  config,
  pkgs,
  lib,
  ...
}:
{
  imports = [
    ./boot.nix
    ./power.nix
    ./network.nix
    ./users.nix
    ./shell.nix
    ./nix.nix
    ./logging.nix
  ];

  services.fwupd.enable = true;
  services.fstrim.enable = true;

  # Intel AX201 wifi needs the non-free iwlwifi firmware blob to create
  # a wlan interface at all — without this, the driver binds but the
  # radio never comes up (silently, no rfkill/NM error). Learned the
  # hard way on 2026-08-26.
  hardware.enableRedistributableFirmware = true;
  environment.systemPackages = with pkgs; [
    pciutils
    usbutils
  ];

  time.timeZone = "Australia/Melbourne";
  i18n.defaultLocale = "en_AU.UTF-8";
  console.keyMap = "us";

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    nerd-fonts.fira-code
    nerd-fonts.hack
    inter
  ];

  fonts.fontconfig.enable = true;
}
