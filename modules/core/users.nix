{ config, pkgs, ... }:
{
	users.users.omniwench = {
		isNormalUser = true;
		description = "Omniwench";
		extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
		shell = pkgs.zsh;
		hashedPassword = "REDACTED";
		homeMode = "711";
	};
}
