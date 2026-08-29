{
  flake.modules.nixos.locale =
    { ... }:
    {
      time.timeZone = "Australia/Melbourne";
      i18n.defaultLocale = "en_AU.UTF-8";
      console.keyMap = "us";
    };
}
