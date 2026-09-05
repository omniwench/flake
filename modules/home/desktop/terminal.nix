{
  flake.modules.homeManager.terminal =
    { ... }:
    let
      shade1 = builtins.fromJSON ''"\u2591"''; # ░
      shade2 = builtins.fromJSON ''"\u2592"''; # ▒
      shade3 = builtins.fromJSON ''"\u2593"''; # ▓
      chevron = builtins.fromJSON ''"\ue0b0"''; # (powerline right triangle)
      nixos = builtins.fromJSON ''"\uf313"''; # (Nerd Font NixOS logo)
    in
    {
      programs.ghostty = {
        enable = true;
        settings = {
          font-family = "FiraCode Nerd Font";
          font-size = 12;
          background-opacity = 0.80;
          background-blur = true;
          background = "#0d0d0d";
          foreground = "#f2f2f2";
          cursor-color = "#fabf7d";
          cursor-text = "#0d0d0d";
          selection-background = "#fabf7d";
          selection-foreground = "#0d0d0d";
          palette = [
            "0=#0d0d0d"
            "1=#ff4d4d"
            "2=#6bcf6b"
            "3=#fabf7d"
            "4=#999999"
            "5=#bfbfbf"
            "6=#cccccc"
            "7=#e6e6e6"
            "8=#4d4d4d"
            "9=#ff7a7a"
            "10=#94e894"
            "11=#ffa040"
            "12=#b3b3b3"
            "13=#d9d9d9"
            "14=#e0e0e0"
            "15=#ffffff"
          ];
        };
      };

      home.sessionVariables = {
        LS_COLORS = "di=01;97";
      };

      programs.starship = {
        enable = true;
        enableZshIntegration = true;
        settings = {
          "$schema" = "https://starship.rs/config-schema.json";
          format = ''
            [${shade1}${shade2}${shade3}](#0d0d0d)$os[${chevron}](bg:#f2f2f2 fg:#0d0d0d)$directory[${chevron}](fg:#f2f2f2 bg:#fabf7d)$git_branch$git_status[${chevron}](fg:#fabf7d bg:#0d0d0d)$nodejs$bun$rust$golang$php[${chevron}](fg:#0d0d0d bg:#f2f2f2)$time[${chevron}](fg:#f2f2f2)
            $character'';
          directory = {
            style = "fg:#0d0d0d bg:#f2f2f2";
            format = "[ $path ]($style)";
            truncation_length = 3;
            truncation_symbol = "…/";
          };
          directory.substitutions = {
            "Documents" = "󰈙 ";
            "Downloads" = " ";
            "Music" = " ";
            "Pictures" = " ";
          };
          git_branch = {
            symbol = "";
            style = "bg:#fabf7d";
            format = "[[ $symbol $branch ](fg:#0d0d0d bg:#fabf7d)]($style)";
          };
          git_status = {
            style = "bg:#fabf7d";
            format = "[[($all_status$ahead_behind )](fg:#0d0d0d bg:#fabf7d)]($style)";
          };
          nodejs = {
            symbol = "";
            style = "bg:#0d0d0d";
            format = "[[ $symbol ($version) ](fg:#f2f2f2 bg:#0d0d0d)]($style)";
          };
          bun = {
            symbol = "";
            style = "bg:#0d0d0d";
            format = "[[ $symbol ($version) ](fg:#f2f2f2 bg:#0d0d0d)]($style)";
          };
          rust = {
            symbol = "";
            style = "bg:#0d0d0d";
            format = "[[ $symbol ($version) ](fg:#f2f2f2 bg:#0d0d0d)]($style)";
          };
          golang = {
            symbol = "";
            style = "bg:#0d0d0d";
            format = "[[ $symbol ($version) ](fg:#f2f2f2 bg:#0d0d0d)]($style)";
          };
          php = {
            symbol = "";
            style = "bg:#0d0d0d";
            format = "[[ $symbol ($version) ](fg:#f2f2f2 bg:#0d0d0d)]($style)";
          };
          time = {
            disabled = false;
            time_format = "%R";
            style = "bg:#f2f2f2";
            format = "[[  $time ](fg:#0d0d0d bg:#f2f2f2)]($style)";
          };
          os = {
            style = "bg:#0d0d0d fg:#ffffff";
            format = "[ $symbol ]($style)";
            disabled = false;
          };
          os.symbols = {
            NixOS = nixos;
            Windows = "󰍲";
            Ubuntu = "󰕈";
            SUSE = "";
            Raspbian = "󰐿";
            Mint = "󰣭";
            Macos = "󰀵";
            Manjaro = "";
            Linux = "󰌽";
            Gentoo = "󰣨";
            Fedora = "󰣛";
            Alpine = "";
            Amazon = "";
            Android = "";
            AOSC = "";
            Arch = "󰣇";
            Artix = "󰣇";
            EndeavourOS = "";
            CentOS = "";
            Debian = "󰣚";
            Redhat = "󱄛";
            RedHatEnterprise = "󱄛";
            Pop = "";
          };
          character = {
            success_symbol = "[❯](bold #fabf7d)";
            error_symbol = "[❯](bold #ff4d4d)";
          };
        };
      };
    };
}
