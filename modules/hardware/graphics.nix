{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:
{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.production;
    open = true; # NVIDIA open kernel module
    modesetting.enable = true;
    nvidiaSettings = true;
    powerManagement.enable = true;
  };

  environment.variables = {
    XL_NVNGXPATH = "${config.hardware.nvidia.package}/lib/nvidia/wine";
  };

  environment.systemPackages = [
    pkgs.btop
  ];
}
