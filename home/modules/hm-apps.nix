{ config, pkgs, pkgs-unstable, ... }:
{
	home.packages = with pkgs; [
		spotify
		obsidian
		bitwarden-desktop
		qbittorrent
		file-roller
	];
	programs.vesktop = {
		enable = true;
		vencord.settings = {
			autoUpdate = true;
			autoUpdateNotification = true;
		};
	};
}
