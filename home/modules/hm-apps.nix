{ config, pkgs, pkgs-unstable, ... }:
{
	home.packages = with pkgs; [
		spotify
		obsidian
		bitwarden-desktop
		qbittorrent
		tmux
		nil
	];
	programs.vesktop = {
		enable = true;
		vencord.settings = {
			autoUpdate = true;
			autoUpdateNotification = true;
		};
	};
}
