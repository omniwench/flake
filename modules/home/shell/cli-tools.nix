{
  flake.modules.homeManager.cli-tools =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        tmux
        restic
        file
        tree
        dust
        eza
        bat
      ];
    };
}
