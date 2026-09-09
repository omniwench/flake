# modules/services/ollama.nix
{
  flake.modules.nixos.ollama =
    { pkgs, ... }:
    {
      services.ollama = {
        enable = true;
        package = pkgs.ollama-cuda; # replaces the removed `acceleration` option
        loadModels = [ "qwen2.5:14b-instruct" ];
      };
    };
}
