{
  flake.modules.homeManager.goxlr =
    { ... }:
    {
      home.file = {
        ".local/share/goxlr-utility/profiles/gadgetmic.goxlr".source = ./assets/goxlr/gadgetmic.goxlr;
        ".local/share/goxlr-utility/mic-profiles/gadget.goxlrMicProfile".source =
          ./assets/goxlr/gadget.goxlrMicProfile;
      };
    };
}
