{ config, pkgs, ... }:
{
	imports = [
		./hardening.nix
		./tpm2.nix
	];
}
