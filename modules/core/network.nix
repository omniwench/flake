{ config, pkgs, ... }:
{
	networking.networkmanager.enable = true;
	
	networking.firewall = {
		enable = true;
		allowedTCPPorts = [ 22000 ];
		allowedUDPPorts = [ 22000 21027 49983 ];
	};
}
