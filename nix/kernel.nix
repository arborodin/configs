
{ config, pkgs, lib, ... }:

{
	system.stateVersion = "26.05";																# https://wiki.nixos.org/wiki/FAQ/When_do_I_update_stateVersion

	nix = {
		settings = {
			nix-path = [
				"nixos-config=/etc/nixos/configuration.nix"
				"nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
			];
			experimental-features = [															# https://wiki.nixos.org/wiki/Flakes
				"nix-command" "flakes"
			];
			substituters = [																	# https://wiki.nixos.org/wiki/Binary_Cache
				"https://cache.nixos.org"
				"https://nixpkgs-wayland.cachix.org"
				"https://hyprland.cachix.org"
			];
			trusted-substituters = [
				"https://cache.nixos.org"
				"https://nixpkgs-wayland.cachix.org"
				"https://hyprland.cachix.org"
			];
			trusted-public-keys = [
				"cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
				"nixpkgs-wayland.cachix.org-1:3lwxaILxMRkVhehr5StQprHdEo4IrE8sRho9R9HOLYA="
				"hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
			];
			trusted-users = [
				"root" "@wheel"
			];
#			auto-optimise-store = true;
		};
		optimise = {																			# https://wiki.nixos.org/wiki/Storage_optimization
			automatic = true;
			dates = [ "00:00" ];
		};
		gc = {
			automatic = true;
			dates = "weekly";
			options = "--delete-older-than 7d";
		};
	};

	fileSystems = {																				# https://wiki.nixos.org/wiki/Filesystems
		"/boot".options = [																		# https://wiki.nixos.org/wiki/Impermanence
			"umask=0077"																		# https://wiki.archlinux.org/title/Umask	# https://en.wikipedia.org/wiki/Umask
		];
		"/".options = [
			"defaults" "usrquota" "jqfmt=vfsv0"
		];
	};

	boot = {
		kernelPackages = pkgs.linuxPackages_latest;												# https://wiki.nixos.org/wiki/Linux_kernel
		kernelModules = [ "kvm-intel" ];
		extraModulePackages = [ ];
		initrd = {
			kernelModules = [ ];
			availableKernelModules = [
				"nvme" "uas" "usb_storage" "usbhid" "sd_mod" "xhci_pci"
			];
		};
		supportedFilesystems = [
			"ntfs"
		];

		loader = {																				# https://wiki.nixos.org/wiki/Bootloader
			efi = {
				canTouchEfiVariables = true;
				efiSysMountPoint = "/boot";
			};
			systemd-boot = {																	# https://wiki.nixos.org/wiki/Systemd
				enable = false;
				memtest86.enable = true;
			};
			grub = {																			# https://wiki.nixos.org/wiki/GNU_GRUB
				enable = true;
				memtest86.enable = true;
				efiSupport = true;
				useOSProber = true;
				device = "nodev";
				extraEntries = ''
					menuentry "Reboot"		{	reboot	}
					menuentry "Poweroff"	{	halt	}
					menuentry "Firmware"	{	fwsetup	}
				'';
			};
			limine = {																			# https://wiki.nixos.org/wiki/Limine # https://wiki.archlinux.org/title/Limine # https://wiki.gentoo.org/wiki/Limine
				enable = false;
				efiSupport = true;
			};
		};
	};

	hardware = {
		enableRedistributableFirmware = true;
		cpu = {																					# https://wiki.archlinux.org/title/Microcode
			intel.updateMicrocode = true;
		};
		graphics = {																			# https://wiki.nixos.org/wiki/Graphics
			enable = true;
			enable32Bit = true;
		};
		bluetooth = {																			# https://wiki.nixos.org/wiki/Bluetooth
			enable = true;
			powerOnBoot = true;
		};
#		logitech.wireless.enable = true;														# https://wiki.archlinux.org/title/Logitech_Unifying_Receiver # https://en.wikipedia.org/wiki/Logitech_Unifying_receiver
#		openrazer.enable = true;																# https://wiki.nixos.org/wiki/Hardware/Razer # https://wiki.archlinux.org/title/Razer_peripherals
	};

	time.timeZone = lib.mkDefault "UTC";
	i18n.defaultLocale = "en_GB.UTF-8";															# https://wiki.nixos.org/wiki/Locales

	console = {
		useXkbConfig = true;
#		font = "Lat2-Terminus16";																# https://wiki.nixos.org/wiki/Console_Fonts
	};

	networking = {																				# https://wiki.nixos.org/wiki/Networking
		networkmanager = {																		# https://wiki.nixos.org/wiki/NetworkManager
			enable = true;
			wifi.backend = "iwd";
		};
		firewall = {																			# https://wiki.nixos.org/wiki/Firewall
			allowedTCPPorts = [ 80 443 ];
		};
	};

	security = {																				# https://wiki.nixos.org/wiki/Security
		rtkit.enable	= true;																	# Pipewire's realtime scheduler.
#		audit.enable	= true;																	# https://wiki.archlinux.org/title/Audit_framework
#		auditd.enable	= true;
#		polkit.enable	= true;																	# https://wiki.archlinux.org/title/Polkit
#		isolate.enable	= true;																	# Untrusted programs sandboxing.
	};
}

# todo;
# https://wiki.archlinux.org/title/ZFS # https://wiki.gentoo.org/wiki/ZFS/rootfs
