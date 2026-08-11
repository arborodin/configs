																																					# Firmware.
{ config, pkgs, lib, modulesPath, ... }:																	# Hardware mounting.

{
	imports = [
		(modulesPath + "/installer/scan/not-detected.nix")
	];

	fileSystems = {
		"/boot" = {
			options = [
				# "dmask=0077"
				# "fmask=0077"
				"umask=0077"
			];
			fsType = "vfat";
			device = "/dev/disk/by-uuid/F7E6-1FFA";
		};

		"/" = {
			fsType = "ext4";
			device = "/dev/disk/by-uuid/aa36f668-727a-4c5c-b440-27e6f559f1ee";
		};
	};

	swapDevices = [{
		device = "/dev/disk/by-uuid/1ceaaf0e-37c0-475a-a6c5-9163586e789f";
	}];
}
