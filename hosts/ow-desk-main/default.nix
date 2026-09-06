{ inputs, config, ... }:
let
  system = "x86_64-linux";
in
{
  flake.nixosConfigurations.ow-desk-main = inputs.nixpkgs.lib.nixosSystem {
    inherit system;
    specialArgs = { inherit inputs; };
    modules = [
      inputs.sops-nix.nixosModules.sops
      inputs.home-manager.nixosModules.home-manager
    ]
    ++ (with config.flake.modules.nixos; [
      ow-desk-main-configuration
      ow-desk-main-hardware

      # Boot & core system
      boot
      users
      secrets
      network

      # Hardware
      graphics-desktop
      storage-desktop
      snapper
      bluetooth

      # System behavior
      power
      logging
      maintenance
      hardening
      kernel-hardening
      apparmor

      # Environment
      nix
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
      deluge
      goxlr
      backup
      gaming
      dualsense
    ])
    ++ [
      {
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.extraSpecialArgs = { inherit inputs; };
        home-manager.users.omniwench = {
          imports = with config.flake.modules.homeManager; [
            identity
            niri
            noctalia
            cursor
            clipboard
            filemanager
            polkit
            apps
            browser
            terminal
            helix
            fastfetch
            gaming
            streaming
            goxlr
          ];
        };
      }
    ];
  };
}
