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
