{
  flake.modules.nixos.users =
    { config, ... }:
    {
      users.mutableUsers = false;

      users.users.omniwench = {
        isNormalUser = true;
        description = "Omniwench";
        extraGroups = [
          "wheel"
          "networkmanager"
          "video"
          "audio"
          "input"
        ];
        hashedPasswordFile = config.sops.secrets.omniwench_password_hash.path;
        homeMode = "711";
      };
    };
}
