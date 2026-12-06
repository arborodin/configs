
{ config, pkgs, ... }:

let
	ps-python = pkgs.python3.withPackages (ps: with ps; [	# https://wiki.nixos.org/wiki/Python
		packaging
		pip
		uv
		attrs

		charset-normalizer
		idna
		certifi
		requests
		httpx

		beautifulsoup4
		soupsieve
		libxml2
		libxslt
		lxml
		internetarchive

		pypdf
		pillow
		fonttools

		numpy
		pandas
		polars
		ipykernel

		iniconfig
		pluggy
		pytest

		tqdm
		tkinter
	]);

	pkgs-r = with pkgs.rPackages; [							# https://wiki.nixos.org/wiki/R
		tidyverse
		ggplot2
		dplyr
		knitr
		pagedown
		rmarkdown

		xts

		sessioninfo
	];

	ps-r = pkgs.rWrapper.override {
		packages = pkgs-r;
	};

	ps-rstudio = pkgs.rstudioWrapper.override {
		packages = pkgs-r;
	};

in {
	environment = {
		systemPackages = with pkgs; [
#			| to:
#			autoconf
#			automake
#			libtool
# 			cmake
#			gnumake
#			patch
#			texinfo
#			file
#			bison
#			flex
#			gettext
#			gsl
#			gnum4
#			gmp.dev
#			gmp.out
#			mpfr.out
#			mpfr.dev
#			libmpc
#			deno

#			gcc
#			llvm											# https://wiki.nixos.org/wiki/LLVM
#			clang
#			clang-tools
#			pkg-config

#			xz
#			zip
#			zstd
#			zlib.dev
#			zlib.out
#			unzip
#			p7zip

#			tree
#			zeno
#			sherlock

#			gpsd
#			patchelf
#			molly-guard
#			microcode-intel									# https://wiki.archlinux.org/title/Microcode
#			microcode-amd

#			sbctl
#			fwupd-efi
#			efibootmgr										# https://wiki.gentoo.org/wiki/Efibootmgr
#			exfatprogs										# https://wiki.gentoo.org/wiki/ExFAT
#			ntfsprogs										# https://wiki.nixos.org/wiki/NTFS
#			ntfs3g
#			| :end

			ffmpeg-full										# https://wiki.nixos.org/wiki/FFmpeg
			pandoc
			poppler-utils
			katex

			texliveFull										# https://wiki.nixos.org/wiki/Tex
			texstudio
			lyx

			ps-python
			ps-r
			ps-rstudio

			julia											# https://wiki.nixos.org/wiki/Julia
			octaveFull

#			dnf5											# https://en.wikipedia.org/wiki/DNF_(software)
#			xbps											# https://docs.voidlinux.org/xbps/
#			pacman											# https://wiki.archlinux.org/title/Pacman
#			gnused											# https://wiki.gentoo.org/wiki/Sed
#			apt												# https://wiki.debian.org/Apt
		];
	};
}
