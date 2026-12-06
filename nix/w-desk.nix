
{ config, pkgs, ... }:

{
#	xdg.portal = {
#		enable = true;
#		 extraPortals = with pkgs; [
#			xdg-utils
#			xdg-desktop-portal
#			xdg-desktop-portal-hyprland
#			kdePackages.xdg-desktop-portal-kde
#		];
#	};

	services = {
		xserver = {
#			enable						= true;		# https://wiki.nixos.org/wiki/Xorg
			xkb.layout					= "us,ru";	# https://wiki.nixos.org/wiki/Keyboard_Layout_Customization
		};
		hardware = {
			openrgb.enable				= true;		# https://wiki.nixos.org/wiki/OpenRGB # https://wiki.archlinux.org/title/OpenRGB
		};

		desktopManager = {							# https://wiki.archlinux.org/title/Desktop_entries
			plasma6.enable				= true;		# https://wiki.nixos.org/wiki/KDE
		};
		displayManager = {
#			autoLogin.user = "";
			plasma-login-manager.enable	= true;		# https://wiki.nixos.org/wiki/Plasma_Login_Manager
		};

		pipewire = {
			enable						= true;		# https://wiki.nixos.org/wiki/PipeWire
			alsa = {
				enable = true;
				support32Bit = true;
			};
			pulse.enable = true;
			jack.enable = true;
		};
		printing.enable					= true;		# https://wiki.nixos.org/wiki/Printing
		automatic-timezoned.enable		= true;
		blueman.enable					= true;

#		flatpak.enable					= true;		# https://wiki.nixos.org/wiki/Flatpak
#		guix.enable						= true;		# https://fzakaria.com/2026/06/05/the-guix-nix-abomination-leveraging-guix-derivations-in-nix

#		udisks2.enable					= false;	# https://wiki.archlinux.org/title/Udisks (enabled in plasma)
#		power-profiles-daemon.enable	= false;
#		thermald.enable					= false;

# 		tlp = {
# 			enable						= false;
# 			settings = {
# 				CPU_SCALING_GOVERNOR_ON_BAT		= "powersave";
# 				CPU_SCALING_GOVERNOR_ON_AC		= "performance";
#
# 				CPU_ENERGY_PERF_POLICY_ON_BAT	= "power";
# 				CPU_ENERGY_PERF_POLICY_ON_AC	= "performance";
#
# 				CPU_MIN_PERF_ON_AC	= 0;
# 				CPU_MAX_PERF_ON_AC	= 100;
# 				CPU_MIN_PERF_ON_BAT	= 0;
# 				CPU_MAX_PERF_ON_BAT	= 20;
#
# 				START_CHARGE_THRESH_BAT0	= 40;
# 				STOP_CHARGE_THRESH_BAT0		= 80;
#
# 				USB_AUTOSUSPEND = 0;
# 			};
# 		};

# 		logind = {									# https://nixos.wiki/wiki/Logind
# 			settings.Login = {
# 				HandleLidSwitch					= "hibernate";
# 				HandleLidSwitchExternalPower	= "hibernate";
# 				HandleLidSwitchDocked			= "ignore";
# 			};
# 		};
	};

	programs = {
		appimage = {
			enable						= true;		# https://wiki.nixos.org/wiki/Appimage
			binfmt = true;
		};

#		nix-ld.enable					= true;		# https://wiki.nixos.org/wiki/Nix-ld

#		uwsm = {
# 			enable						= false;	# https://wiki.nixos.org/wiki/UWSM
# 			waylandCompositors = {
# 				sway = {
# 					prettyName = "Sway";
# 					comment = "Managed by UWSM.";
# 					binPath = "/run/current-system/sw/bin/sway";
# 				};
# 			};
#		hyprland = {
#			enable						= true;		# https://wiki.nixos.org/wiki/Hyprland # https://wiki.hypr.land/Nix
# 			withUWSM = true;
# 			xwayland.enable = true;
# 		};
#		niri.enable						= false;	# https://wiki.nixos.org/wiki/Niri
#		river-classic.enable			= false;
#		};

#		solaar.enable					= true;		# https://wiki.nixos.org/wiki/Logitech_MX_Master # https://nixos.wiki/wiki/Logitech_Unifying_Receiver

#		gnupg.agent = {
# 			enable						= true;
# 			enableSSHSupport = true;
# 			pinentryPackage = pkgs.pinentry-qt;
# 		};
	};

	environment = {
		systemPackages = with pkgs; [
#			wireplumber								# https://wiki.archlinux.org/title/WirePlumber (messes discord up)

#			libsForQt5.qtimageformats
#			qt5.qtwayland
#			qt6.qtwayland

#			wayland
#			wayland-utils
#			wayland-protocols
#			wayland-scanner
#			wl-clipboard
#			wl-clipboard-rs
#			wl-clipboard-x11
#			wl-clip-persist

#			wayfire
#			wayfire-with-plugins
#			wf-recorder
#			wf-touch
#			wf-config
#			wayfirePlugins.wcm
#			wayfirePlugins.wf-shell
#			wayfirePlugins.wayfire-plugins-extra

#			waybar
#			waybar-mpris
#			waybar-lyric
#			gpu-usage-waybar
#			wttrbar

#			dms-shell
#			noctalia-shell

#			hypr
#			hyprlang
#			hyprland
#			hyprpaper
#			hyprpicker
#			hyprlauncher
#			hyprpolkitagent

#			adapta-backgrounds
#			adapta-kde-theme
#			adapta-gtk-theme

#			input-remapper
			openrgb-with-all-plugins
			openrazer-daemon						# https://wiki.gentoo.org/wiki/OpenRazer
			polychromatic

#			logitech-udev-rules
#			ltunify
		];
	};
}
