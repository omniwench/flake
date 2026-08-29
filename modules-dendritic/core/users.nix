{
  flake.modules.nixos.users =
    { ... }:
    {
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
        hashedPassword = "REDACTED";
        homeMode = "711";
      };
    };
}
