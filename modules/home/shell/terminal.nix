{
  flake.modules.homeManager.terminal =
    { ... }:
    let
      chevron = builtins.fromJSON ''"\ue0b0"''; # (powerline sharp right divider)
      roundLeft = builtins.fromJSON ''"\ue0b6"''; # (powerline left round cap)
      roundRight = builtins.fromJSON ''"\ue0b4"''; # (powerline right round cap)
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
            [${roundLeft}](fg:#262626)$username[${chevron}](bg:#f2f2f2 fg:#262626)$directory[${chevron}](fg:#f2f2f2 bg:#fabf7d)$git_status[${chevron}](fg:#fabf7d bg:#262626)$nodejs$bun$rust$golang$php[${chevron}](fg:#262626 bg:#f2f2f2)$time[${roundRight}](fg:#f2f2f2)
            $character'';
          username = {
            style_user = "fg:#f2f2f2 bg:#262626";
            style_root = "fg:#ff4d4d bg:#262626";
            format = "[$user ]($style)";
            show_always = true;
            disabled = false;
          };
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
          git_status = {
            style = "bg:#fabf7d";
            format = "[[ ($all_status$ahead_behind )](fg:#0d0d0d bg:#fabf7d)]($style)";
          };
          nodejs = {
            symbol = "";
            style = "bg:#262626";
            format = "[[ $symbol($version) ](fg:#f2f2f2 bg:#262626)]($style)";
          };
          bun = {
            symbol = "";
            style = "bg:#262626";
            format = "[[ $symbol($version) ](fg:#f2f2f2 bg:#262626)]($style)";
          };
          rust = {
            symbol = "";
            style = "bg:#262626";
            format = "[[ $symbol($version) ](fg:#f2f2f2 bg:#262626)]($style)";
          };
          golang = {
            symbol = "";
            style = "bg:#262626";
            format = "[[ $symbol($version) ](fg:#f2f2f2 bg:#262626)]($style)";
          };
          php = {
            symbol = "";
            style = "bg:#262626";
            format = "[[ $symbol($version) ](fg:#f2f2f2 bg:#262626)]($style)";
          };
          time = {
            disabled = false;
            time_format = "%R";
            style = "bg:#f2f2f2";
            format = "[[ $time](fg:#0d0d0d bg:#f2f2f2)]($style)";
          };
          character = {
            success_symbol = "[❯](bold #fabf7d)";
            error_symbol = "[❯](bold #ff4d4d)";
          };
        };
      };
    };
}
