{ config, pkgs, lib, ... }:

{
	nixpkgs = {
		config = {
			allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [				# https://www.gnu.org/philosophy/nonfree-games.html
				"steam" "steam-unwrapped" "steam-run" "steam-runtime" "steam-original"
				"rpcs3"
			];
		};
	};

#	virtualisation = {
#		libvirtd.enable = false;					# https://wiki.archlinux.org/title/Libvirt
#		waydroid = {								# https://wiki.nixos.org/wiki/Waydroid
#			enable = false;
#			package = pkgs.waydroid-nftables;
#		};
#	};

	programs = {
#		mtr.enable						= false;	# https://wiki.nixos.org/wiki/Mtr
#		virt-manager.enable				= true;

		steam.enable					= true;		# https://wiki.nixos.org/wiki/Steam
		gamemode.enable					= true;		# https://wiki.nixos.org/wiki/GameMode
		gamescope.enable				= true;
	};

	environment = {
		systemPackages = with pkgs; [
#			qemu									# https://wiki.nixos.org/wiki/QEMU

#			scrcpy
#			qtscrcpy
#			android-tools							# https://wiki.nixos.org/wiki/Android

#			bottles									# https://wiki.nixos.org/wiki/Bottles
			winetricks
#			protontricks
#			protonplus
													# https://wiki.nixos.org/wiki/Category:Gaming # https://wiki.nixos.org/wiki/Gaming
			lutris									# https://wiki.nixos.org/wiki/Lutris
#			lutris-free
#			lutris-unwrapped
#			heroic									# https://wiki.nixos.org/wiki/Heroic_Games_Launcher
#			heroic-unwrapped
#			legendary-gl
#			rare
#			itch
#			retroarch-full							# https://wiki.nixos.org/wiki/RetroArch
#			retroarch-free
#			dolphin-emu								# https://nixos.wiki/wiki/Dolphin_Emulator
#			mednafen
			ppsspp
#			vita3k
#			pcsx2
#			rpcs3
			ruffle
		] ++
		(with wineWow64Packages; [					# https://wiki.nixos.org/wiki/Wine
			stable
			staging
			waylandFull
		]);
	};
}
