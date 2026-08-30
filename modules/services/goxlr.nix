{
  flake.modules.nixos.goxlr =
    { ... }:
    {
      services.goxlr-utility = {
        enable = true;
        autoStart.xdg = true;
      };

      home-manager.users.omniwench.home.file = {
        ".local/share/goxlr-utility/profiles/gadgetmic.goxlr".source = ./assets/goxlr/gadgetmic.goxlr;
        ".local/share/goxlr-utility/mic-profiles/gadget.goxlrMicProfile".source =
          ./assets/goxlr/gadget.goxlrMicProfile;
        ".config/goxlr-utility/settings.json".source = ./assets/goxlr/settings.json;
      };
    };
}
