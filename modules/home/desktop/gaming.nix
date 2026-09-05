{
  flake.modules.homeManager.gaming =
    { config, pkgs, ... }:
    {
      home.packages = with pkgs; [
        prismlauncher
        xivlauncher
      ];

      # DXVK spoofs the NVIDIA GPU ID by default, breaking GPU detection/DLSS
      home.file.".config/ffxiv/dxvk.conf".text = ''
        dxgi.hideNvidiaGpu = False
        d3d9.hideNvidiaGpu = False
      '';

      home.sessionVariables = {
        DXVK_CONFIG_FILE = "${config.home.homeDirectory}/.config/ffxiv/dxvk.conf";
      };
    };
}
