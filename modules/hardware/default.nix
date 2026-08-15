{ config, pkgs, ... }:
{
	imports = [
		./cpu.nix
		./graphics.nix
	];
}
