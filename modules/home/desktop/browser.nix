{
  flake.modules.homeManager.browser =
    { pkgs, ... }:
    let
      firefox-vpn = pkgs.writeShellScriptBin "firefox-vpn" ''
        exec ${pkgs.ivpn}/bin/ivpn splittun -appadd \
          ${pkgs.firefox}/bin/firefox --no-remote -P vpn "$@"
      '';
    in
    {
      programs.firefox = {
        enable = true;
        profiles.default = {
          isDefault = true;
          search = {
            force = true;
            default = "google";
          };
          extraConfig =
            (builtins.readFile (
              pkgs.fetchurl {
                url = "https://raw.githubusercontent.com/arkenfox/user.js/master/user.js";
                sha256 = "sha256-5KszxpFImRdc9wNeDlei1/CKyIfY+VfxGZ5+Sbvn4z4=";
              }
            ))
            + ''
              user_pref("signon.rememberSignons", false);
              user_pref("privacy.sanitize.sanitizeOnShutdown", false);
            '';
        };
        profiles.vpn = {
          isDefault = false;
          id = 1;
        };
      };

      home.packages = [ firefox-vpn ];

      xdg.desktopEntries.firefox-vpn = {
        name = "Firefox (VPN)";
        genericName = "Web Browser";
        exec = "firefox-vpn %u";
        icon = "firefox";
        type = "Application";
        categories = [
          "Network"
          "WebBrowser"
        ];
      };
    };
}
