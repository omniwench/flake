{ pkgs, osConfig, ... }:

let
  dxvk-nvapi = pkgs.fetchzip {
    url = "https://github.com/jp7677/dxvk-nvapi/releases/download/vX.Y.Z/dxvk-nvapi-vX.Y.Z.tar.gz";
    hash = pkgs.lib.fakeHash;
    stripRoot = false;
  };
in
{
  home.file = {
    ".xlcore/wineprefix/drive_c/windows/system32/nvapi64.dll".source = "${dxvk-nvapi}/x64/nvapi64.dll";
    ".xlcore/wineprefix/drive_c/windows/syswow64/nvapi.dll".source = "${dxvk-nvapi}/x32/nvapi.dll";
    "Games/Final Fantasy XIV/ffxiv/game/nvngx.dll".source =
      "${osConfig.hardware.nvidia.package}/lib/nvidia/wine/nvngx.dll";
    "Games/Final Fantasy XIV/ffxiv/game/_nvngx.dll".source =
      "${osConfig.hardware.nvidia.package}/lib/nvidia/wine/_nvngx.dll";
  };

  home.sessionVariables = {
    WINEDLLOVERRIDES = "nvapi,nvapi64=n";
    DXVK_ENABLE_NVAPI = "1";
  };
}
