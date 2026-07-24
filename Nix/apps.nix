                                                # Standalones.
{ config, pkgs, lib, ... }:                     # For everything DE integrative.

{
  programs = {
    # mtr.enable = true;                        # SUID wrappers.
    # gnupg.agent = {
    #   enable = true;
    #   enableSSHSupport = true;
    # };

    git.enable = true;                          # https://wiki.nixos.org/wiki/Git
    zsh.enable = true;                          # https://wiki.nixos.org/wiki/Zsh
    neovim.enable = true;                       # https://nixos.wiki/wiki/Neovim
    tmux.enable = true;                         # https://nixos.wiki/wiki/Tmux
    appimage.enable = true;                     # https://wiki.nixos.org/wiki/Appimage
    firefox.enable = true;                      # https://wiki.nixos.org/wiki/Firefox
    hyprland.enable = true;                     # https://wiki.nixos.org/wiki/Hyprland      # https://wiki.hypr.land/Nix
    niri.enable = true;                         # https://wiki.nixos.org/wiki/Niri
    yazi.enable = false;                        # https://wiki.nixos.org/wiki/Yazi
    mosh.enable = false;                        # https://wiki.nixos.org/wiki/Mosh
    foot.enable = true;
    kdeconnect.enable = false;                  # https://wiki.nixos.org/wiki/KDE_Connect
    obs-studio.enable = true;                   # https://wiki.nixos.org/wiki/OBS_Studio

    steam.enable = true;                        # https://wiki.nixos.org/wiki/Steam         # https://wiki.nixos.org/wiki/Games
  };

  environment = {
    systemPackages = with pkgs; [               # https://search.nixos.org/packages
      efibootmgr
      exfatprogs
      gparted
      deno
      curl
      wget
      yt-dlp
      aria2
      qbittorrent
      # localsend
      # rofi
      alejandra
      vicinae                                   # https://blog.ricardof.dev/vicinae-the-everything-launcher-for-linux/
      flameshot                                 # https://wiki.nixos.org/wiki/Flameshot
      # grim
      # gifski
      # tree
      kitty                                     # https://wiki.nixos.org/wiki/Kitty
      # ghostty
      # alacritty
      vim                                       # https://nixos.wiki/wiki/Vim
      vscodium                                  # https://nixos.wiki/wiki/VSCodium
      zathura
      mpv                                       # https://wiki.nixos.org/wiki/MPV
      freetube
      libreoffice-qt6-fresh                     # https://nixos.wiki/wiki/LibreOffice
      gimp
      krita
      # audacity
      joplin-cli
      joplin-desktop
      nextcloud-client                          # https://wiki.nixos.org/wiki/Nextcloud
      element-desktop
      rssguard
      # chromium                                # https://wiki.nixos.org/wiki/Chromium
      legcord                                   # https://wiki.nixos.org/wiki/Discord
      ruffle
      ppsspp
      rpcs3
      # qemu                                    # https://wiki.nixos.org/wiki/QEMU
      # mullvad                                 # https://wiki.nixos.org/wiki/Mullvad_VPN
      # mullvad-vpn
      # mullvad-browser
      winetricks                                # https://nixos.wiki/wiki/Wine
      wineWow64Packages.stable
      wineWow64Packages.staging
      wineWow64Packages.waylandFull
      # kdePackages.ark
      # kdePackages.kate
      # kdePackages.konsole
      # kdePackages.yakuake
      # kdePackages.dolphin                     # https://wiki.nixos.org/wiki/Dolphin
      # kdePackages.kio
      # kdePackages.kio-fuse
      # kdePackages.kio-extras
      # kdePackages.kdenlive
    ];
    variables = {                               # https://wiki.nixos.org/wiki/Environment_variables
      EDITOR = "nvim";
      TERMINAL = "kitty";
    };
    sessionVariables = {
      NIXOS_OZONE_WL = "1";                     # Hint Electron apps to use Wayland.
    };
  };
}
