
{
  description = "Arborodin's Flake";

  inputs = {
    nixpkgs.url         = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixpkgs-stable.url  = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-wayland.url = "github:nix-community/nixpkgs-wayland";         # https://wiki.nixos.org/wiki/Wayland
    home-manager.url    = "github:nix-community/home-manager";            # https://wiki.nixos.org/wiki/Home_Manager
    hyprland.url        = "github:hyprwm/Hyprland";
    # catppuccin.url      = "github:catppuccin/nix";
    # zen-browser.url     = "github:0xc000022070/zen-browser-flake";          # https://wiki.nixos.org/wiki/Zen_Browser
    # helium.url          = "github:schembriaiden/helium-browser-nix-flake";
    # alejandra.url       = "github:kamadorueda/alejandra";
    # nil.url             = "github:oxalica/nil";
  };

  outputs = {
    self, nixpkgs, nixpkgs-stable, home-manager, ...
  } @ inputs: {
    nixosConfigurations = {
      idofront = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [ ./configuration.nix ];
      };
    };
  };
}
