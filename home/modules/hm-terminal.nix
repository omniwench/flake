{ config, pkgs, ... }:
let
  # Built from raw codepoints via fromJSON so the Nix source stays plain
  # ASCII — pasting the literal glyphs directly keeps getting mangled
  # in transit and silently dropping the chevrons.
  shade1 = builtins.fromJSON ''"\u2591"''; # ░
  shade2 = builtins.fromJSON ''"\u2592"''; # ▒
  shade3 = builtins.fromJSON ''"\u2593"''; # ▓
  chevron = builtins.fromJSON ''"\ue0b0"''; # (powerline right triangle)
in
{
  programs.ghostty = {
    enable = true;
    settings = {
      font-family = "Hack Nerd Font";
      font-size = 12;
      background-opacity = 0.80;
      background-blur = true;

      background = "#0d0d0d";
      foreground = "#f2f2f2";
      cursor-color = "#ff7a00";
      cursor-text = "#0d0d0d";
      selection-background = "#ff7a00";
      selection-foreground = "#0d0d0d";

      palette = [
        "0=#0d0d0d"
        "1=#ff4d4d"
        "2=#6bcf6b"
        "3=#ff7a00"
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
        [${shade1}${shade2}${shade3}](#0d0d0d)$os[${chevron}](bg:#f2f2f2 fg:#0d0d0d)$directory[${chevron}](fg:#f2f2f2 bg:#ff7a00)$git_branch$git_status[${chevron}](fg:#ff7a00 bg:#0d0d0d)$nodejs$bun$rust$golang$php[${chevron}](fg:#0d0d0d bg:#f2f2f2)$time[ ${chevron}](fg:#f2f2f2)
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
        style = "bg:#ff7a00";
        format = "[[ $symbol $branch ](fg:#0d0d0d bg:#ff7a00)]($style)";
      };

      git_status = {
        style = "bg:#ff7a00";
        format = "[[($all_status$ahead_behind )](fg:#0d0d0d bg:#ff7a00)]($style)";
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
        success_symbol = "[❯](bold #ff7a00)";
        error_symbol = "[❯](bold #ff4d4d)";
      };
    };
  };
}
