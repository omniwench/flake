{ config, pkgs, ... }:
{
	# Automatic Security Updates
	system.autoUpgrade = {
		enable = true;
		allowReboot = false; # no unattended reboot
	};

	# Deny SSH by default
	services.openssh.enable = false;
}
