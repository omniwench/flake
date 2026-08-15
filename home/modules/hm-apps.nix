{ config, pkgs, pkgs-unstable, ... }:
{
	home.packages = with pkgs; [
		vesktop
		spotify
		obsidian
		bitwarden-desktop
		qbittorrent
	] ++ [
		pkgs-unstable.claude-code
	];
}
