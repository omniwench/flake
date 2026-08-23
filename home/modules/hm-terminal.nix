{ config, pkgs, ... }:
let
  # Built from raw codepoints via fromJSON so the Nix source stays plain
  # ASCII — pasting the literal glyphs directly kept getting mangled in
  # transit and silently dropping the chevrons.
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
      background-opacity = 0.90;
      background-blur = true;

      theme = "Espresso";
    };
  };
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      "$schema" = "https://starship.rs/config-schema.json";

      format = ''
        [${shade1}${shade2}${shade3}](#141414)$os[${chevron}](bg:#262626 fg:#141414)$directory[${chevron}](fg:#262626 bg:#404040)$git_branch$git_status[${chevron}](fg:#404040 bg:#7a7a7a)$nodejs$bun$rust$golang$php[${chevron}](fg:#7a7a7a bg:#d9d9d9)$time[ ](fg:#d9d9d9)
        $character'';

      directory = {
        style = "fg:#f5f5f5 bg:#262626";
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
        style = "bg:#404040";
        format = "[[ $symbol $branch ](fg:#ffb400 bg:#404040)]($style)";
      };

      git_status = {
        style = "bg:#404040";
        format = "[[($all_status$ahead_behind )](fg:#cfcfcf bg:#404040)]($style)";
      };

      nodejs = {
        symbol = "";
        style = "bg:#7a7a7a";
        format = "[[ $symbol ($version) ](fg:#141414 bg:#7a7a7a)]($style)";
      };

      bun = {
        symbol = "";
        style = "bg:#7a7a7a";
        format = "[[ $symbol ($version) ](fg:#141414 bg:#7a7a7a)]($style)";
      };

      rust = {
        symbol = "";
        style = "bg:#7a7a7a";
        format = "[[ $symbol ($version) ](fg:#141414 bg:#7a7a7a)]($style)";
      };

      golang = {
        symbol = "";
        style = "bg:#7a7a7a";
        format = "[[ $symbol ($version) ](fg:#141414 bg:#7a7a7a)]($style)";
      };

      php = {
        symbol = "";
        style = "bg:#7a7a7a";
        format = "[[ $symbol ($version) ](fg:#141414 bg:#7a7a7a)]($style)";
      };

      time = {
        disabled = false;
        time_format = "%R";
        style = "bg:#d9d9d9";
        format = "[[  $time ](fg:#141414 bg:#d9d9d9)]($style)";
      };

      os = {
        style = "bg:#141414 fg:#ffffff";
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
        success_symbol = "[❯](bold #ffb400)";
        error_symbol = "[❯](bold #ff5555)";
      };
    };
  };
}
