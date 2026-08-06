                                                # Nightly standalones.
{ config, inputs, pkgs, lib, ... }:             # Flake-extended settings.

{
  programs = {
    hyprland = {
      package       = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
      portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
    };
  };

  nixpkgs = {
    overlays = [
      inputs.nixpkgs-wayland.overlay
    ];
  };

  environment = {
    systemPackages = [
      inputs.nixpkgs-wayland.packages.${pkgs.stdenv.hostPlatform.system}.wev
      # inputs.alejandra.defaultPackage.${system}
    ];
  };
}
