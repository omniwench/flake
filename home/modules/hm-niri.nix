{ ... }:
{
  programs.niri.settings.outputs = {
    "HDMI-A-1" = {
      mode = {
        width = 1920;
        height = 1080;
        refresh = 239.964;
      };
      position = {
        x = 0;
        y = 0;
      };
    };
    "DP-1" = {
      mode = {
        width = 1920;
        height = 1080;
        refresh = 239.964;
      };
      position = {
        x = 1920;
        y = 0;
      };
    };
  };
}
