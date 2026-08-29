{
  flake.modules.nixos.gaming =
    { pkgs, ... }:
    {
      # Steam
      programs.steam = {
        enable = true;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = false;
        gamescopeSession.enable = true;
      };

      # Performance
      programs.gamemode.enable = true;

      # Controller Compatability
      hardware.steam-hardware.enable = true;

      # Compatability + Packages
      environment.systemPackages = with pkgs; [
        mangohud
        gamescope
        protonup-qt
        wineWow64Packages.stable
        winetricks
        vulkan-tools
        heroic
        lutris
      ];
    };
}
