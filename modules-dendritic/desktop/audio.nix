{
  flake.modules.nixos.audio =
    { pkgs, ... }:
    {
      security.rtkit.enable = true;
      environment.systemPackages = [ pkgs.pavucontrol ];
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        wireplumber.enable = true;
        wireplumber.extraConfig."51-goxlr-labels" = {
          "monitor.alsa.rules" = [
            {
              matches = [ { "node.name" = "~alsa_input.usb-TC-Helicon_GoXLRMini.*Headset.*"; } ];
              actions.update-props = {
                "node.description" = "GoXLR Mic";
                "node.nick" = "GoXLR Mic";
              };
            }
            {
              # TBD: Console or Line In — untested, ambiguous without GoXLR utility meters or known port wiring
              matches = [ { "node.name" = "~alsa_input.usb-TC-Helicon_GoXLRMini.*Line4.*"; } ];
              actions.update-props = {
                "node.description" = "GoXLR Line 4 (TBD)";
                "node.nick" = "GoXLR Line 4";
              };
            }
            {
              # TBD: Console or Line In — untested, ambiguous without GoXLR utility meters or known port wiring
              matches = [ { "node.name" = "~alsa_input.usb-TC-Helicon_GoXLRMini.*Line5.*"; } ];
              actions.update-props = {
                "node.description" = "GoXLR Line 5 (TBD)";
                "node.nick" = "GoXLR Line 5";
              };
            }
            {
              matches = [ { "node.name" = "~alsa_output.usb-TC-Helicon_GoXLRMini.*Headphones.*"; } ];
              actions.update-props = {
                "node.description" = "GoXLR Chat";
                "node.nick" = "GoXLR Chat";
              };
            }
            {
              matches = [ { "node.name" = "~alsa_output.usb-TC-Helicon_GoXLRMini.*Line1.*"; } ];
              actions.update-props = {
                "node.description" = "GoXLR Game";
                "node.nick" = "GoXLR Game";
              };
            }
            {
              matches = [ { "node.name" = "~alsa_output.usb-TC-Helicon_GoXLRMini.*Line2.*"; } ];
              actions.update-props = {
                "node.description" = "GoXLR Music";
                "node.nick" = "GoXLR Music";
              };
            }
            {
              matches = [ { "node.name" = "~alsa_output.usb-TC-Helicon_GoXLRMini.*Line3.*"; } ];
              actions.update-props = {
                "node.description" = "GoXLR Line Out";
                "node.nick" = "GoXLR Line Out";
              };
            }
            {
              matches = [ { "node.name" = "~alsa_output.usb-TC-Helicon_GoXLRMini.*Speaker.*"; } ];
              actions.update-props = {
                "node.description" = "GoXLR System";
                "node.nick" = "GoXLR System";
              };
            }
          ];
        };
      };
    };
}
