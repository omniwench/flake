{ config, pkgs, pkgs-unstable, ... }:
{
	home.packages = with pkgs; [
		wl-clipboard
		cliphist
		grim
		slurp
		seahorse
		pavucontrol
		file-roller
		unzip
		zip
	];

	programs.ghostty = {
		enable = true;
		settings = {
      			theme = "Onenord";
      			font-family = "FiraCode Nerd Font";
			font-size = 12;
		};
	};
}
