{ inputs, config, ... }:
let
  system = "x86_64-linux";
  pkgs-unstable = import inputs.nixpkgs-unstable {
    inherit system;
    config.allowUnfree = true;
  };
in
{
  flake.nixosConfigurations.ow-desktop = inputs.nixpkgs.lib.nixosSystem {
    inherit system;
    specialArgs = { inherit inputs pkgs-unstable; };
    modules = [
      ../../hosts/ow-desktop/configuration.nix
      inputs.sops-nix.nixosModules.sops
      inputs.home-manager.nixosModules.home-manager
      config.flake.modules.nixos.hardening
      config.flake.modules.nixos.gaming
      config.flake.modules.nixos.vpn
      config.flake.modules.nixos.goxlr
      config.flake.modules.nixos.backup
      config.flake.modules.nixos.graphics
      config.flake.modules.nixos.storage-desktop
      config.flake.modules.nixos.fonts
      config.flake.modules.nixos.locale
      config.flake.modules.nixos.shell
      config.flake.modules.nixos.boot
      config.flake.modules.nixos.power
      config.flake.modules.nixos.network
      config.flake.modules.nixos.users
      config.flake.modules.nixos.nix-config
      config.flake.modules.nixos.logging
      config.flake.modules.nixos.maintenance
      config.flake.modules.nixos.packages
      config.flake.modules.nixos.desktop-session
      config.flake.modules.nixos.niri
      config.flake.modules.nixos.greeter
      config.flake.modules.nixos.portals
      config.flake.modules.nixos.audio
      config.flake.modules.nixos.bluetooth
      {
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.extraSpecialArgs = { inherit inputs pkgs-unstable; };
        home-manager.users.omniwench = {
          imports = [
            config.flake.modules.homeManager.identity
            config.flake.modules.homeManager.niri
            config.flake.modules.homeManager.noctalia
            config.flake.modules.homeManager.cursor
            config.flake.modules.homeManager.clipboard
            config.flake.modules.homeManager.filemanager
            config.flake.modules.homeManager.polkit
            config.flake.modules.homeManager.apps
            config.flake.modules.homeManager.browser
            config.flake.modules.homeManager.gaming
            config.flake.modules.homeManager.streaming
            config.flake.modules.homeManager.helix
            config.flake.modules.homeManager.terminal
          ];
        };
      }
    ];
  };
}
