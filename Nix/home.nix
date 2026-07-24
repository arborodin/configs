{ config, system, inputs, pkgs, ... }:

{
  home.username = "arborodin";
  home.homeDirectory = "/home/arborodin";

  # Packages that should be installed to the user profile.
  home.packages = with pkgs; [
    zip
    xz
    unzip
    p7zip
    oh-my-zsh
    oh-my-posh
    # zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.specific
  ];

  # basic configuration of git, please change to your own
  programs.git = {
    enable = true;
    #userName = "";
    #userEmail = "";
    settings = {
        init.defaultBranch = "main";
    };
  };

  # Catpussy thing
  catppuccin = {
    enable = true;
    flavor = "mocha";
    accent = "blue";
  };

  # This value determines the home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update home Manager without changing this value. See
  # the home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "26.05";

  # Let home Manager install and manage itself.
  programs.home-manager.enable = true;
}
