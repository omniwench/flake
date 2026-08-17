{ config, pkgs, ... }:
{
  # --- Steam ---
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = false;
    gamescopeSession.enable = true;
  };

  # --- Performance ---
  programs.gamemode.enable = true;

  # --- Compatibility / utilities ---
  environment.systemPackages = with pkgs; [
    mangohud
    gamescope
    protonup-qt
    wineWowPackages.stable
    winetricks
  ];
}
