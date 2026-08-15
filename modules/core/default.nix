{ config, pkgs, lib, ... }:
{
	imports = [
		./boot.nix
		./network.nix
		./users.nix
		./shell.nix
		./nix.nix
		./logging.nix
	];
	
	services.fwupd.enable = true;
	services.fstrim.enable = true;
	
	time.timeZone = "Australia/Melbourne";
	i18n.defaultLocale = "en_AU.UTF-8";
	console.keyMap = "us";
	
	fonts.packages = with pkgs; [
		jetbrains-mono
		noto-fonts
		noto-fonts-cjk-sans
		noto-fonts-color-emoji
		nerd-fonts.jetbrains-mono
	];
	
	fonts.fontconfig.enable = true;
}
