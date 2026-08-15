{ config, pkgs, pkgs-unstable, ... }:
{
	home.packages = with pkgs; [
		vesktop
		spotify
		obsidian
		bitwarden
		qbittorrent
	] ++ [
		pkgs-unstable.claude-code
	];
}
