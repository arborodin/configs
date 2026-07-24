{ config, system, inputs, pkgs, ... }:

{
  home = {
    stateVersion = "26.05";
    username = "arborodin";
    homeDirectory = "/home/arborodin";

    packages = with pkgs; [
      zip
      xz
      unzip
      p7zip
      oh-my-zsh
      oh-my-posh
      # zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.specific
    ];
  };

  programs = {
    home-manager.enable = true;
    git = {
      enable = true;
      settings = {
        init.defaultBranch = "main";
        user = {
          name = "arborodin";
          # email = "";
        };
      };
    };
  };

  catppuccin = {
    enable = true;
    flavor = "mocha";
    accent = "blue";
  };
}
