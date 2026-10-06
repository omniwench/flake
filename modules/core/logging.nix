{
  flake.modules.nixos.logging =
    { ... }:
    {
      services.journald.extraConfig = ''
        SystemMaxUse=500M
        Compress=yes
        MaxRetentionSec=30day
      '';
    };
}
