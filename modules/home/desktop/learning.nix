{
  flake.modules.homeManager.learning =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        (symlinkJoin {
          name = "anki";
          paths = [ anki ];
          buildInputs = [ makeWrapper ];
          postBuild = ''
            wrapProgram $out/bin/anki --set QT_QPA_PLATFORM xcb
          '';
        })
      ];

      home.sessionVariables = {
        ANKI_BASE = "$HOME/Documents/ccna/anki";
      };
    };
}
