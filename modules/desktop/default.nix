{ config, pkgs, ... }:
{
	imports = [
		./wayland.nix
		./portals.nix
		./audio.nix
		./bluetooth.nix
	];

	# Session Auth
	security.polkit.enable = true;

	# Login Manager
	services.greetd = {
		enable = true;
		settings = {
			default_session = {
				command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd sway";
				user = "greeter";
			};
		};
	};
	
	# Keyring
	services.gnome.gnome-keyring.enable = true;
	security.pam.services.swaylock = {};
	security.pam.services.greetd.enableGnomeKeyring = true;

	# Low Level System Packages
	environment.systemPackages = with pkgs; [
		dconf
		gvfs
	];
	programs.dconf.enable = true;
	services.udisks2.enable = true;
}
