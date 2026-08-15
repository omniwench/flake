{ config, pkgs, ... }:
{
	# Required for TPM2 LUKS auto-unlock to work from the initrd
	boot.initrd.systemd.enable = true;

	security.tpm2 = {
		enable = true;
		pkcs11.enable = true;
	};
	
	#TPM2 enrollment happens post-boot as a one-time manual step in Phase 4
}
