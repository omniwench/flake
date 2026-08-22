{ ... }:
{
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        width = 50;
        lines = 12;
        font = "monospace:size=14";
      };
      colors = {
        background = "1a1a1aee";
        text = "e0e0e0ff";
        match = "7fc8ffff";
        selection = "2a2a2aff";
        selection-match = "7fc8ffff";
        selection-text = "ffffffff";
        border = "505050ff";
      };
    };
  };
}
