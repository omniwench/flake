{ config, pkgs, ... }:
{
	programs.sway.enable = true;
	# SwayFX itself is installed in home-manager hm-desktop.nix
	# This is underlying infrastructure

	environment.sessionVariables = {
		NIXOS_OZONE_WL = "1";
		MOZ_ENABLE_WAYLAND = "1";
		QT_QPA_PLATFORM = "wayland";
		SDL_VIDEODRIVER = "wayland";
		XCURSOR_THEME = "Bibata_Modern_Classic";
		XCURSOR_SIZE = "24";
	};
}
