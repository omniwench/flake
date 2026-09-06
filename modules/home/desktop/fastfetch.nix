{
  flake.modules.homeManager.fastfetch =
    { ... }:
    let
      iconLinux = builtins.fromJSON ''"\uf17c"''; # nf-fa-linux
      iconKernel = builtins.fromJSON ''"\uf2db"''; # nf-fa-microchip
      iconUptime = builtins.fromJSON ''"\uf017"''; # nf-fa-clock_o
      iconPackage = builtins.fromJSON ''"\uf187"''; # nf-fa-archive
      iconShell = builtins.fromJSON ''"\uf489"''; # nf-oct-terminal
      iconWm = builtins.fromJSON ''"\uf009"''; # nf-fa-th_large
      iconTerminal = builtins.fromJSON ''"\ue795"''; # nf-dev-terminal
      iconCpu = builtins.fromJSON ''"\uf2db"''; # nf-fa-microchip
      iconGpu = builtins.fromJSON ''"\uf108"''; # nf-fa-desktop
      iconMemory = builtins.fromJSON ''"\uf538"''; # nf-fa-memory
      iconDisk = builtins.fromJSON ''"\uf0a0"''; # nf-fa-hdd_o
    in
    {
      programs.fastfetch = {
        enable = true;
        settings = {
          logo = {
            source = "nixos_small";
            padding = {
              top = 2;
              left = 2;
            };
          };
          display = {
            separator = " → ";
            color = {
              keys = "38;2;250;191;125"; # #fabf7d orange
              title = "37;1";
            };
          };
          modules = [
            {
              type = "title";
              format = "{6}@{7}";
            }
            "separator"
            {
              type = "os";
              key = "${iconLinux} OS";
            }
            {
              type = "kernel";
              key = "${iconKernel} Kernel";
            }
            {
              type = "uptime";
              key = "${iconUptime} Uptime";
            }
            {
              type = "packages";
              key = "${iconPackage} Packages";
            }
            {
              type = "shell";
              key = "${iconShell} Shell";
            }
            {
              type = "wm";
              key = "${iconWm} Compositor";
            }
            {
              type = "terminal";
              key = "${iconTerminal} Terminal";
            }
            "break"
            {
              type = "cpu";
              key = "${iconCpu} CPU";
            }
            {
              type = "gpu";
              key = "${iconGpu} GPU";
            }
            {
              type = "memory";
              key = "${iconMemory} Memory";
            }
            {
              type = "disk";
              key = "${iconDisk} Disk";
            }
            "break"
            "colors"
          ];
        };
      };
    };
}
