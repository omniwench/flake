{ config, pkgs, ... }:
{
	services.journald.extraConfig = ''
		SystemMaxUses=500M
		Compress=yes
		MaxRetentionSec=30day
	'';
}
