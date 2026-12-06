
{ config, pkgs, ... }:

{
	programs = {
		git.enable						= true;		# https://wiki.nixos.org/wiki/Git
		zsh = {
			enable						= true;		# https://wiki.nixos.org/wiki/Zsh
			enableCompletion = true;
			autosuggestions.enable = true;
			syntaxHighlighting.enable = true;

			ohMyZsh = {
				theme = "afowler";
				plugins = [
					"git" "z"
				];
			};

			setOptions = [ "HIST_IGNORE_ALL_DUPS" ];
			histFile = "$HOME/.zsh_history";
			histSize = 10000;

			shellAliases = {
				ll = "ls -l";
				edit = "sudo -e";
				update = "sudo nixos-rebuild switch";
			};
		};
		bash.enable						= true;		# https://wiki.nixos.org/wiki/Bash
		fish.enable						= true;		# https://wiki.nixos.org/wiki/Fish

		neovim = {
			enable						= true;		# https://wiki.nixos.org/wiki/Neovim
			defaultEditor = true;
		};
		vim = {
			enable						= true;		# https://wiki.nixos.org/wiki/Vim
			defaultEditor = false;
			package = pkgs.vim-full;
		};
#		mosh.enable						= true;		# https://wiki.nixos.org/wiki/Mosh
#		yazi.enable						= true;		# https://wiki.nixos.org/wiki/Yazi
# 		tmux = {
# 			enable						= false;	# https://wiki.nixos.org/wiki/Tmux
# 			clock24 = true;
# 		};
#		foot = {
# 			enable						= true;		# https://wiki.archlinux.org/title/Foot
# 			enableZshIntegration = true;
# 			enableBashIntegration = true;
# 			enableFishIntegration = true;
# 		};

#		obs-studio = {
#			enable						= true;		# https://wiki.nixos.org/wiki/OBS_Studio
#			package = (pkgs.obs-studio.override {
#				cudaSupport = true;
#			});
#			plugins = with pkgs.obs-studio-plugins; [
#				wlrobs
#				obs-backgroundremoval
#				obs-pipewire-audio-capture
#				obs-vaapi
#				obs-gstreamer
#				obs-vkcapture
#			];
#		};
	};

	environment = {
		systemPackages = with pkgs; [
#			| to:
#			forgejo
#			forgejo-lts
#			forgejo-cli
#			forgejo-runner

#			_7zip-zstd-rar
#			p7zip-rar
#			py7zr
#			john

#			oh-my-zsh
#			oh-my-posh

#			kitty									# https://wiki.nixos.org/wiki/Kitty
#			ghostty
#			alacritty

#			vscodium								# https://wiki.nixos.org/wiki/VSCodium
#			zed-editor								# https://wiki.nixos.org/wiki/Zed
#			gram									# https://wiki.nixos.org/wiki/Gram
#			micro-with-wl-clipboard
#			alejandra

#			lf
#			ranger									# https://wiki.nixos.org/wiki/Ranger
#			nnn
#			superfile
#			yaziPlugins.gvfs
#			yaziPlugins.wl-clipboard

#			mako
#			dunst
#			fnott
#			tiramisu

#			rofi
#			rofi-top
#			rofi-vpn
#			rofi-pass
#			rofi-calc
#			rofimoji
#			raffi
#			fuzzel
#			vicinae									# https://blog.ricardof.dev/vicinae-the-everything-launcher-for-linux/
#			albert
#			sherlock-launcher
#			iwmenu
#			bzmenu
#			pwmenu

#			copyq
#			clipse
#			cliphist
#			cursor-clip
#			flameshot								# https://wiki.nixos.org/wiki/Flameshot
#			grim
#			slurp
#			satty
#			swappy

#			nauty
#			clips
#			torque
#			| :end

			gparted
			quota

			peazip

			mpv										# https://wiki.nixos.org/wiki/MPV
			vlc
			zathura
			calibre
			libreoffice-qt							# https://wiki.nixos.org/wiki/LibreOffice
			imagemagickBig							# https://wiki.archlinux.org/title/ImageMagick
			gimp
			krita
#			hugin
#			panotools
#			gifski
#			gifsicle
			inkscape								# https://wiki.nixos.org/wiki/Inkscape
			fontforge-gtk
#			blender									# https://wiki.nixos.org/wiki/Blender
			audacity
#			handbrake
#			mkvtoolnix

#			vimPlugins.vim-airline

			krename
		] ++
		(with kdePackages; [
#			qtwayland
#			kio
#			kio-fuse
#			kio-extras
#			kimageformats
#			ark
#			kate
#			dolphin							# https://wiki.nixos.org/wiki/Dolphin
#			konsole
#			yakuake
			kdenlive
		]);

# 		variables = {										# https://wiki.nixos.org/wiki/Environment_variables
# 			EDITOR = "nvim";
# 			TERMINAL = "kitty";
# 		};
# 		sessionVariables = {
# 			# NIXOS_OZONE_WL = "1";							# Hint Electron apps to use Wayland.
# 		};
	};
}
