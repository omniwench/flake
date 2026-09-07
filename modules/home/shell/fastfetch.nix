{
  flake.modules.homeManager.fastfetch =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.fastfetch ];
      xdg.configFile."fastfetch/config.jsonc".source = ./assets/fastfetch.jsonc;
    };
}
