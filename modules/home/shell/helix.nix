{
  flake.modules.homeManager.helix =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.nil ];
      programs.helix = {
        enable = true;
        themes.asiimov = {
          palette = {
            bg = "#0d0d0d";
            bg-alt = "#1a1a1a";
            fg = "#f2f2f2";
            fg-dim = "#999999";
            white = "#ffffff";
            gray = "#4d4d4d";
            orange = "#fabf7d";
            orange-dim = "#cc6200";
            red = "#ff4d4d";
            green = "#6bcf6b";
            yellow = "#ffa040";
            selection-bg = "#3d2a14";
          };
          "ui.background" = {
            bg = "bg";
          };
          "ui.text" = {
            fg = "fg";
          };
          "ui.text.focus" = {
            fg = "white";
            modifiers = [ "bold" ];
          };
          "ui.cursor.primary" = {
            fg = "bg";
            bg = "orange";
          };
          "ui.cursor.match" = {
            fg = "orange";
            modifiers = [ "bold" ];
          };
          "ui.cursorline.primary" = {
            bg = "bg-alt";
          };
          "ui.selection" = {
            fg = "white";
            bg = "selection-bg";
          };
          "ui.linenr" = {
            fg = "fg-dim";
            bg = "bg";
          };
          "ui.linenr.selected" = {
            fg = "orange";
            modifiers = [ "bold" ];
          };
          "ui.statusline" = {
            fg = "fg";
            bg = "bg-alt";
          };
          "ui.statusline.inactive" = {
            fg = "fg-dim";
            bg = "bg";
          };
          "ui.statusline.normal" = {
            fg = "bg";
            bg = "orange";
            modifiers = [ "bold" ];
          };
          "ui.statusline.insert" = {
            fg = "bg";
            bg = "white";
            modifiers = [ "bold" ];
          };
          "ui.statusline.select" = {
            fg = "bg";
            bg = "fg-dim";
            modifiers = [ "bold" ];
          };
          "ui.popup" = {
            fg = "fg";
            bg = "bg-alt";
          };
          "ui.window" = {
            fg = "gray";
          };
          "ui.help" = {
            fg = "fg";
            bg = "bg-alt";
          };
          "ui.menu" = {
            fg = "fg";
            bg = "bg-alt";
          };
          "ui.menu.selected" = {
            fg = "bg";
            bg = "orange";
          };
          "ui.virtual.whitespace" = {
            fg = "gray";
          };
          "ui.virtual.indent-guide" = {
            fg = "gray";
          };
          "ui.virtual.ruler" = {
            bg = "bg-alt";
          };
          "diagnostic.error" = {
            underline = {
              color = "red";
              style = "curl";
            };
          };
          "diagnostic.warning" = {
            underline = {
              color = "yellow";
              style = "curl";
            };
          };
          "comment" = {
            fg = "fg-dim";
            modifiers = [ "italic" ];
          };
          "keyword" = {
            fg = "orange";
            modifiers = [ "bold" ];
          };
          "keyword.control" = {
            fg = "orange";
            modifiers = [ "bold" ];
          };
          "keyword.operator" = {
            fg = "orange";
          };
          "function" = {
            fg = "white";
            modifiers = [ "bold" ];
          };
          "function.builtin" = {
            fg = "white";
          };
          "type" = {
            fg = "orange-dim";
          };
          "type.builtin" = {
            fg = "orange-dim";
          };
          "constant" = {
            fg = "orange";
          };
          "constant.numeric" = {
            fg = "orange";
          };
          "constant.builtin" = {
            fg = "orange";
            modifiers = [ "bold" ];
          };
          "string" = {
            fg = "fg-dim";
          };
          "variable" = {
            fg = "fg";
          };
          "variable.builtin" = {
            fg = "white";
            modifiers = [ "bold" ];
          };
          "variable.parameter" = {
            fg = "fg";
            modifiers = [ "italic" ];
          };
          "punctuation" = {
            fg = "fg-dim";
          };
          "operator" = {
            fg = "fg";
          };
          "attribute" = {
            fg = "orange-dim";
          };
          "namespace" = {
            fg = "fg-dim";
          };
          "tag" = {
            fg = "orange";
          };
          "markup.heading" = {
            fg = "orange";
            modifiers = [ "bold" ];
          };
          "markup.bold" = {
            fg = "white";
            modifiers = [ "bold" ];
          };
          "markup.italic" = {
            fg = "fg";
            modifiers = [ "italic" ];
          };
          "markup.link.url" = {
            fg = "orange";
            modifiers = [ "underlined" ];
          };
          "diff.plus" = {
            fg = "green";
          };
          "diff.minus" = {
            fg = "red";
          };
          "diff.delta" = {
            fg = "yellow";
          };
          "error" = {
            fg = "red";
            modifiers = [ "bold" ];
          };
          "warning" = {
            fg = "yellow";
          };
          "info" = {
            fg = "fg-dim";
          };
          "hint" = {
            fg = "fg-dim";
          };
        };
        settings = {
          theme = "asiimov";
          editor = {
            line-number = "absolute";
            cursorline = true;
            indent-guides.render = true;
          };
        };
        languages = {
          language = [
            {
              name = "nix";
              auto-format = true;
              language-servers = [ "nil" ];
            }
          ];
          language-server.nil = {
            command = "nil";
          };
        };
      };
    };
}
