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
      audio-goxlr

      # Services / opt-in features
      vpn
      deluge
      ollama
      goxlr
      backup
      gaming
      dualsense

    ])
    ++ [
      {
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
              streaming
              goxlr
              pi-agent
              learning
            ];
            niri-host.outputsFile = ../../modules/home/desktop/assets/niri-outputs-desktop.kdl;
          };
        };
      }
    ];
  };
}
