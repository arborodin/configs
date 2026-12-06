
{ config, pkgs, ... }:

{
	nixpkgs = {
		config = {
			permittedInsecurePackages = [
				"electron-41.10.7"
			];
		};
	};

# 	services = {
#		fwupd.enable					= true;		# https://wiki.nixos.org/wiki/Fwupd
#		gvfs.enable						= true;		# https://wiki.nixos.org/wiki/MTP # https://wiki.archlinux.org/title/Media_Transfer_Protocol
#		openssh.enable					= false;	# https://wiki.nixos.org/wiki/SSH
#		tailscale.enable				= false;	# https://wiki.nixos.org/wiki/Tailscale
#		syncthing = {
# 			enable						= false;	# https://wiki.nixos.org/wiki/Syncthing
# 			openDefaultPorts = true;
# 		};

#		clamav = {									# https://wiki.nixos.org/wiki/Clamav
#			daemon.enable				= false;
#			scanner.enable				= false;
#			updater.enable				= false;
#		};
# 	};

	programs = {
		firefox.enable					= true;		# https://wiki.nixos.org/wiki/Firefox
#		thunderbird.enable				= true;		# https://wiki.nixos.org/wiki/Thunderbird

#		kdeconnect.enable				= true;		# https://wiki.nixos.org/wiki/KDE_Connect
	};

	environment = {
		systemPackages = with pkgs; [
			curl
			wget
			parallel-full
			aria2
			rsync
			ripgrep
			ast-grep
			yt-dlp
			parabolic

			qbittorrent-enhanced

#			httrack
#			go-mtpfs
#			localsend
#			nextcloud-client						# https://wiki.nixos.org/wiki/Nextcloud
#			joplin-desktop

#			chromium								# https://wiki.nixos.org/wiki/Chromium
#			freetube
#			rssguard

#			tor
#			tor-browser
#			torctl
#			torsocks
#			torrserver
#			keepassxc
#			bitwarden-cli
#			bitwarden-desktop
#			mullvad									# https://wiki.nixos.org/wiki/Mullvad_VPN
#			mullvad-vpn
#			mullvad-browser
#			proton-vpn
#			proton-vpn-cli
#			proton-pass
#			proton-pass-cli
#			proton-authenticator
#			protonmail-desktop
#			protonmail-bridge
#			protonmail-bridge-gui
#			protonmail-export
#			electron-mail

			goofcord								# https://wiki.nixos.org/wiki/Discord
#			legcord
#			webcord-vencord
#			element-desktop							# https://wiki.nixos.org/wiki/Matrix
#			ayugram-desktop							# https://wiki.nixos.org/wiki/Telegram
#			 signal-desktop							# https://wiki.nixos.org/wiki/Signald
#			mollysocket								# https://wiki.nixos.org/wiki/MollySocket
#			matterbridge
		];
	};
}
