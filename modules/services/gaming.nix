{
  flake.modules.nixos.gaming =
    { pkgs, ... }:
    {
      programs.steam = {
        enable = true;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = false;
        gamescopeSession.enable = true;
      };
      programs.gamemode.enable = true;
      hardware.steam-hardware.enable = true;

      environment.systemPackages = with pkgs; [
        mangohud
        gamescope
        protonup-qt
        wineWow64Packages.stable
        winetricks
        vulkan-tools
        heroic
      ];
    };
}
