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
      inputs.zen-browser.packages."${system}".default
    ];
  };

  imports = [
    # inputs.zen-browser.homeModules.twilight # default / twilight / beta / beta-unwrapped
  ];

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

    # zen-browser.enable = true;
  };

  catppuccin = {
    enable = true;
    flavor = "mocha";
    accent = "blue";
  };
}

