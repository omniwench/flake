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
    ]
    ++ (with config.flake.modules.nixos; [
      # Boot & core system
      boot
      nix-config
      users
      network

      # Hardware
      graphics
      storage-desktop
      bluetooth

      # System behavior
      power
      logging
      maintenance
      hardening

      # Environment
      locale
      shell
      fonts
      packages

      # Desktop session
      desktop-session
      niri
      greeter
      portals
      audio

      # Services / opt-in features
      vpn
      goxlr
      backup
      gaming
    ])
    ++ [
      {
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.extraSpecialArgs = { inherit inputs pkgs-unstable; };
        home-manager.users.omniwench = {
          imports = with config.flake.modules.homeManager; [
            # Identity & core
            identity

            # Desktop shell
            niri
            noctalia
            cursor

            # Desktop utilities
            clipboard
            filemanager
            polkit

            # Applications
            apps
            browser
            terminal
            helix

            # Gaming / streaming
            gaming
            streaming
          ];
        };
      }
    ];
  };
}
