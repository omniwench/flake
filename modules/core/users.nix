{
  flake.modules.nixos.users =
    { config, ... }:
    {
      users.mutableUsers = false;

      users.groups.downloads = { };

      users.users.omniwench = {
        isNormalUser = true;
        description = "Omniwench";
        extraGroups = [
          "wheel"
          "networkmanager"
          "video"
          "audio"
          "input"
          "downloads"
        ];
        hashedPasswordFile = config.sops.secrets.omniwench_password_hash.path;
        homeMode = "711";
      };
    };
}
