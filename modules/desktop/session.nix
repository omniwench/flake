{
  flake.modules.nixos.desktop-session =
    { pkgs, ... }:
    {
      security.polkit.enable = true;
      security.pam.services.sddm.enableGnomeKeyring = true;
      programs.xfconf.enable = true;

      environment.systemPackages = with pkgs; [
        dconf
        udisks2
      ];
      programs.dconf.enable = true;
      services.udisks2.enable = true;
      services.gvfs.enable = true;

      environment.sessionVariables = {
        NIXOS_OZONE_WL = "1";
      };
    };
}
