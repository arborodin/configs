                                                # Standalone settings.
{ config, pkgs, lib, ... }:

{
  programs = {
    zsh = {
      enableCompletion = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;

      setOptions = [ "HIST_IGNORE_ALL_DUPS" ];
      histFile = "$HOME/.zsh_history";
      histSize = 10000;

      shellAliases = {
        ll = "ls -l";
        edit = "sudo -e";
        update = "sudo nixos-rebuild switch";
      };

      ohMyZsh = {
        theme = "afowler";
        plugins = [
          "git" "z"
        ];
      };
    };

    uwsm = {
      # You must configure the waylandCompositors suboptions so that UWSM knows which compositors to manage.
      waylandCompositors = {
        sway = {
          prettyName = "Sway";
          comment = "Sway compositor managed by UWSM";
          binPath = "/run/current-system/sw/bin/sway";
        };
      };
    };

    hyprland = {
      # withUWSM = true;
      # xwayland.enable = true;
    };

    neovim = {
      defaultEditor = true;
    };

    appimage = {
      binfmt = true;
    };

    tmux = {
      clock24 = true;
    };

    foot = {
      enableBashIntegration = true;
      enableFishIntegration = true;
      enableZshIntegration = true;
    };

    obs-studio = {
      plugins = with pkgs.obs-studio-plugins; [
        wlrobs
        obs-backgroundremoval
        obs-pipewire-audio-capture
        obs-vaapi                               # AMD hardware acceleration (optional).
        obs-gstreamer
        obs-vkcapture
        ];

      package = ( pkgs.obs-studio.override {    # Nvidia hardware acceleration (optional).
        cudaSupport = true;
      });
    };

    gnupg.agent = {
      enableSSHSupport = true;
    };
  };
}
