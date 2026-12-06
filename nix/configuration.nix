
{ config, pkgs, lib, modulesPath, ... }:

{
	users.users = {
		"rtm" = {																# NOTE: User {"rtm"}.
			isNormalUser = true;
			description = "♪~";													# NOTE: User description {"♪~"}.
			extraGroups = [
				"wheel" "networkmanager" "kvm" "openrazer"
			];
		};
	};

	networking.hostName = "idofront"; 											# NOTE: Host {"idofront"}.

	nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

	fileSystems = {
		"/boot" = {
			fsType = "vfat";
			device = "/dev/disk/by-uuid/53D8-FE24";
		};
		"/" = {
			fsType = "ext4";
			device = "/dev/disk/by-uuid/80493fb1-ccf5-476d-8888-604f466b5872";
		};
	};
	swapDevices = [{
		device = "/dev/disk/by-uuid/1071ac24-3d92-4a5f-a357-51c8d05e2c65";
	}];

	imports = [
		(modulesPath + "/installer/scan/not-detected.nix")

		./kernel.nix

		./w-hub.nix
		./w-desk.nix
		./w-denv.nix
		./w-tool.nix
		./w-emul.nix
		./w-font.nix
	];
}

# todo;
# disko
