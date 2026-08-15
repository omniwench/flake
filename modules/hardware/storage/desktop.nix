{ config, pkgs, ... }:
{
	# Declaritive Swapfile
	# No swap on desktop, this is an OOM buffer only, not RAM-matched
	# 32GBof physical ram - 16gb is a proprtionate buffer, not 1:1

	swapDevices = [
		{
			device = "/swap/swapfile";
			size = 16 * 1024; # 16GB
		}
	];
	
	fileSystems."/swap" = {
		device = "/dev/mapper/cryptroot";
		fsType = "btrfs";
		options = [ "subvol=@swap" "noatime" ];
	};

	# Non root storage mounts
	# UUIDsm only obtainable after post-install via `blkid` - fill in once partitioned

#	fileSystems."/mnt/hdd1" = {
#		device = "/dev/disk/by-uuid/REPLACE-ME";
#		fsType = "btrfs";
#		options = [ "compress=zstd" "autodefrag" ];
#	};

	fileSystems."/mnt/backup" = {
		device = "/dev/disk/by-uuid/08fe77f2-66fa-4ebb-868c-cf6284d9450f";
		fsType = "btrfs";
		options = [ "compress=zstd" "autodefrag" ];
	};

#	SNAPPER CONFIG GOES HERE

}
