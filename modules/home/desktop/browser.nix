{
  flake.modules.homeManager.browser =
    { pkgs, ... }:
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
              // --- Local overrides ---
              // Keep Firefox's built-in password manager disabled (using Bitwarden instead)
              user_pref("signon.rememberSignons", false);
              // Don't clear cookies/site data on shutdown — keep logged-in sessions persistent
              user_pref("privacy.sanitize.sanitizeOnShutdown", false);
            '';
        };
      };
    };
}
