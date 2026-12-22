{ inputs, config, ... }:
let
  system = "x86_64-linux";
in
{
  flake.nixosConfigurations.ow-lap-main = inputs.nixpkgs.lib.nixosSystem {
    inherit system;
    specialArgs = { inherit inputs; };
    modules = [
      inputs.sops-nix.nixosModules.sops
      inputs.home-manager.nixosModules.home-manager
    ]
    ++ (with config.flake.modules.nixos; [
      ow-lap-main-configuration
      ow-lap-main-hardware
      # Boot & core system
      boot
      users
      secrets
      network
      # Hardware
      graphics-laptop
      storage-laptop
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
      gaming
    ])
    ++ [
      {
        greeterOutput = "eDP-1";
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          extraSpecialArgs = { inherit inputs; };
          users.omniwench = {
            imports = with config.flake.modules.homeManager; [
              identity
              cli-tools
              terminal
              helix
              fastfetch
              niri
              noctalia
              cursor
              clipboard
              filemanager
              polkit
              apps
              browser
              gaming
            ];
            niri-host.outputsFile = ../../modules/home/desktop/assets/niri-outputs-laptop.kdl;
            programs.noctalia.settings.lockscreen.monitors = [ "eDP-1" ];
          };
        };
      }
    ];
  };
}
