                                          # Home Manager.
{ config, pkgs, lib, ... }:               # User defined settings.

{
  home = {
    stateVersion = "26.05";
    username = "arborodin";
    homeDirectory = "/home/arborodin";
  };

  imports = with inputs; [
    zen-browser.homeModules.default       # default / twilight / beta / beta-unwrapped
    nixcord.homeModules.nixcord
  ];

  programs = {
    home-manager.enable = true;
    zen-browser.enable = true;
  };

  catppuccin = {
    enable = true;
    flavor = "mocha";
    accent = "blue";
  };
}

