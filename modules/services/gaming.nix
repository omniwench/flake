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
      networking.firewall = {
        allowedTCPPorts = [
          27015
          27036
        ];
        allowedTCPPortRanges = [
          {
            from = 6695;
            to = 6699;
          }
        ];
        allowedUDPPorts = [
          4950
          4955
          27015
        ];
        allowedUDPPortRanges = [
          {
            from = 27031;
            to = 27036;
          }
        ];
      };
    };
}
