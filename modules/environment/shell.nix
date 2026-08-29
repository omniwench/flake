{
  flake.modules.nixos.shell =
    { pkgs, ... }:
    {
      programs.zsh.enable = true;
      environment.shells = [ pkgs.zsh ];
      users.users.omniwench.shell = pkgs.zsh;
    };
}
