                                                # Standalone settings.
{ config, pkgs, lib, ... }:

{
  programs = {
    zsh = {
      enableCompletion = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;

      ohMyZsh = {
        theme = "afowler";
        plugins = [
          "git"
          "z"
        ];
      };

      shellAliases = {
        ll = "ls -l";
        edit = "sudo -e";
        update = "sudo nixos-rebuild switch";
      };

      histSize = 10000;
      histFile = "$HOME/.zsh_history";
      setOptions = [ "HIST_IGNORE_ALL_DUPS" ];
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
  };
}
