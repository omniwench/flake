{
  flake.modules.homeManager.polkit =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs.kdePackages.polkit-kde-agent-1
      ];

      systemd.user.services.polkit-kde-agent = {
        Unit = {
          Description = "PolicyKit Authentication Agent (KDE)";
          After = [ "graphical-session.target" ];
          PartOf = [ "graphical-session.target" ];
        };
        Service = {
          ExecStart = "${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1";
          Restart = "on-failure";
        };
        Install = {
          WantedBy = [ "graphical-session.target" ];
        };
      };
    };
}
