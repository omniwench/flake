{
  flake.modules.homeManager.cli-tools =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        tmux
        nodejs
        restic
        file
        tree
        dust
        eza
        bat
      ];
    };
}
