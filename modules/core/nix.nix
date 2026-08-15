{ config, pkgs, ... }:
{
	nixpkgs.config.allowUnfree = true;
	nix.settings.experimental-features = ["nix-command" "flakes" ];
	nix.optimise.automatic = true;

	nix.gc = {
		automatic = true;
		dates = "weekly";
		options = "--delete-older-than 14d";
	};

	boot.loader.systemd-boot.configurationLimit = 10;
}
