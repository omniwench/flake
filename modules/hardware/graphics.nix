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
    # If stable driver lags, switch to:
    # package = pkgs-unstable.linuxPackages.nvidiaPackages.production;

    open = true; # NVIDIA open kernel module
    modesetting.enable = true;
    nvidiaSettings = true;
  };

  environment.systemPackages = [
    pkgs.btop
  ];
}
