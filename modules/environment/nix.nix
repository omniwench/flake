{
  flake.modules.nixos.nix =
    { pkgs, ... }:
    {
      nixpkgs.config.allowUnfree = true;
      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];
      nix.settings.substituters = [ "https://noctalia.cachix.org" ];
      nix.settings.trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      ];
      nix.optimise.automatic = true;
      boot.loader.systemd-boot.configurationLimit = 10;

      programs.nh = {
        enable = true;
        flake = "/home/omniwench/nixos-dotfiles";
        clean = {
          enable = true;
          extraArgs = "--keep-since 14d --keep 10";
        };
      };

      environment.systemPackages = [ pkgs.nix-output-monitor ];
    };
}
