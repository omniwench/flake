{
  flake.modules.homeManager.streaming =
    { pkgs, ... }:
    {
      programs.obs-studio = {
        enable = true;
        plugins = with pkgs.obs-studio-plugins; [
          obs-vaapi
          obs-pipewire-audio-capture
          obs-vkcapture
          obs-backgroundremoval
        ];
      };

      home.packages = [
        pkgs.streamdeck-ui
      ];

      # TODO: Spout2PW + OBS-PWVideo (Warudo -> OBS bridge) — not in nixpkgs,
      # needs a custom stdenv.mkDerivation pulling the GitHub release tarball.
      # See: https://spout2pw.lina.yt/
    };
}
