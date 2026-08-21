{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:
{
  home.packages = with pkgs; [
    wl-clipboard
    cliphist
    grim
    slurp
    tree
    utterly-nord-plasma
    nordzy-cursor-theme
    catppuccin-cursors.mochaDark
  ];

  # KDE Plasma Configuration
  programs.plasma = {
    enable = true;

    configFile."ksmserverrc"."General"."loginMode" = "emptySession";

    workspace = {
      theme = "breeze-dark";
      colorScheme = "CatppuccinMocha";
      iconTheme = "breeze-dark";
      cursor = {
        theme = "catppuccin-mocha-dark-cursors";
        size = 24;
      };
    };

    panels =
      let
        launchers = [
          "applications:org.kde.dolphin.desktop"
          "applications:firefox.desktop"
          "applications:vesktop.desktop"

          "applications:steam.desktop"
          "applications:xivlauncher.desktop"
        ];

        sharedWidgets = [
          "org.kde.plasma.kickoff"
          {
            name = "org.kde.plasma.icontasks";
            config = {
              General = {
                launchers = builtins.concatStringsSep "," launchers;
                showOnlyCurrentScreen = false;
              };
            };
          }
          "org.kde.plasma.marginsseparator"
          "org.kde.plasma.panelspacer"
          {
            name = "org.kde.plasma.systemtray";
            config = {
              General = {
                extraItems = "org.kde.plasma.networkmanagement";
                hiddenItems =
                  "org.kde.plasma.clipboard,"
                  + "org.kde.plasma.notifications,"
                  + "org.kde.plasma.battery,"
                  + "org.kde.plasma.mediacontroller";
              };
            };
          }
          "org.kde.plasma.digitalclock"
        ];
      in
      [
        {
          location = "bottom";
          screen = 0;
          widgets = sharedWidgets;
        }
        {
          location = "bottom";
          screen = 1;
          widgets = sharedWidgets;
        }
      ];

    # Keyboard Shortcuts
    hotkeys.commands."launch-ghostty" = {
      name = "Launch Ghostty";
      key = "Meta+Return";
      command = "ghostty";
    };
  };

  # QT Configuration
  qt = {
    enable = true;
    style.name = "breeze";
    platformTheme.name = "kde";
  };
}
