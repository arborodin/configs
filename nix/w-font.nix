
{ config, pkgs, ... }:

{
	fonts = {									# https://wiki.nixos.org/wiki/Fonts
		enableDefaultPackages = true;
		packages = with pkgs; [
			noto-fonts
			noto-fonts-lgc-plus
			noto-fonts-cjk-sans
			noto-fonts-color-emoji

			fira-code
			fira-code-symbols
			fira-math

			julia-mono
			jetbrains-mono

			dina-font
			gyre-fonts
			dejavu_fonts

			liberation_ttf
			freefont_ttf
			unifont
			unifont_upper

			proggyfonts
			monocraft
			miracode
			scientifica
			curie
		] ++
		(with nerd-fonts; [
			noto
			hack
			fira-code
			space-mono
			roboto-mono
			commit-mono
			intone-mono
			blex-mono
			im-writing
			liberation
			inconsolata
			open-dyslexic
		])++
		[
			nerd-fonts."m+"
			mplus-outline-fonts.githubRelease
		];
	};
}
