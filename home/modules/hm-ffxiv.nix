{ config, pkgs, ... }:
{
  home.packages = [
    pkgs.xivlauncher
  ];

  # DXVK by default hides/spoofs the real NVIDIA GPU ID to avoid NVAPI
  # crashes in some engines. This breaks proper GPU detection and DLSS.
  home.file.".config/ffxiv/dxvk.conf".text = ''
    dxgi.hideNvidiaGpu = False
    d3d9.hideNvidiaGpu = False
  '';

  home.sessionVariables = {
    DXVK_CONFIG_FILE = "${config.home.homeDirectory}/.config/ffxiv/dxvk.conf";
  };
}
