{
  flake.modules.homeManager.noctalia =
    {
      pkgs,
      inputs,
      config,
      ...
    }:
    {
      imports = [ inputs.noctalia.homeModules.default ];

      xdg.configFile."noctalia/palettes/Asiimov.json".source = ./assets/Asiimov.json;
      xdg.dataFile."noctalia-assets/nixos-logo.svg".source = ./assets/nixos-logo.svg;

      programs.noctalia = {
        enable = true;
        systemd.enable = true;
        settings = {
          theme = {
            mode = "dark";
            source = "custom";
            custom_palette = "Asiimov";
          };

          osd.kinds = {
            lock_keys = false;
            privacy = false;
            media = false;
          };

          lockscreen = {
            monitors = [ "DP-1" ];
          };

          widget.launcher = {
            custom_image = "${config.home.homeDirectory}/.local/share/noctalia-assets/nixos-logo.svg";
            custom_image_colorize = true;
            color = "secondary";
            icon_color = "secondary";
            anchor = true;
            scale = 1.5;
          };

          shell = {
            launch_apps_as_systemd_services = true;
            font_family = "Inter";
            greeter_sync.auto_sync = true;
          };

          accessibility.ui_scale = 1.1;

          bar.default = {
            background_opacity = 0.95;
            concave_edge_corners = false;
            font_family = "Inter Display";
            margin_ends = 0;
            padding = 8;
            radius = 0;
            scale = 1.1;
            shadow = false;
            thickness = 36;
            start = [
              "launcher"
              "spacer_3"
              "workspaces"
            ];
            center = [ ];
            end = [
              "clock"
              "spacer_2"
              "notifications"
              "spacer_6"
              "bluetooth"
              "spacer_5"
              "network"
              "spacer_4"
              "session"
            ];
          };

          control_center = {
            hidden_tabs = [
              "monitor"
              "power"
              "weather"
              "screen-time"
            ];
            shortcuts = [
              { type = "wifi"; }
              { type = "bluetooth"; }
            ];
          };

          desktop_widgets.enabled = false;
          dock.icon_size = 35;

          wallpaper = {
            enabled = true;
            directory = "${config.home.homeDirectory}/Pictures/Walls";
            default.path = "${config.home.homeDirectory}/Pictures/Walls/wallhaven-6lkdmq.jpg";
            monitors."DP-1".path = "${config.home.homeDirectory}/Pictures/Walls/wallhaven-6lkdmq.jpg";
            monitors."HDMI-A-1".path = "${config.home.homeDirectory}/Pictures/Walls/wallhaven-6lkdmq.jpg";
          };

          widget = {
            bluetooth.scale = 1.1;
            clock = {
              font_family = "Inter";
              format = "{:%-I:%M %p | %a, %b %-d}";
              scale = 0.9;
            };
            network = {
              scale = 1.1;
              show_label = false;
            };
            notifications.scale = 1.1;
            session.scale = 1.1;
            spacer_2.type = "spacer";
            spacer_3.type = "spacer";
            spacer_4.type = "spacer";
            spacer_5.type = "spacer";
            spacer_6.type = "spacer";
            workspaces = {
              hide_when_empty = true;
              show_labels = false;
            };
          };
        };
      };
    };
}
