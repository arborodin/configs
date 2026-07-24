
{
  description = "Arborodin's Flake";

  inputs = {
    nixpkgs.url         = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixpkgs-stable.url  = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-wayland.url = "github:nix-community/nixpkgs-wayland";           # https://wiki.nixos.org/wiki/Wayland
    home-manager.url    = "github:nix-community/home-manager";              # https://wiki.nixos.org/wiki/Home_Manager
    hyprland.url        = "github:hyprwm/Hyprland";
    catppuccin.url      = "github:catppuccin/nix";                          # https://nix.catppuccin.com
    zen-browser.url     = "github:0xc000022070/zen-browser-flake";          # https://wiki.nixos.org/wiki/Zen_Browser
    helium.url          = "github:schembriaiden/helium-browser-nix-flake";
    alejandra.url       = "github:kamadorueda/alejandra";
    nil.url             = "github:oxalica/nil";
  };

  outputs = {
    self,
    nixpkgs, nixpkgs-stable, home-manager,
    catppuccin, zen-browser, helium, alejandra, nil,
    ...
  } @ inputs: let
    systems = [
      "i686-linux"
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];
    forAllSystems = nixpkgs.lib.genAttrs systems;
  in {
    nixosConfigurations = {
      idofront = nixpkgs.lib.nixosSystem rec {                            # Define <HOST>.
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./configuration.nix

          catppuccin.nixosModules.catppuccin
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = {
                inherit inputs;
                system = "x86_64-linux";
              };
              backupFileExtension = "HMBackup";
              users = {
                arborodin = {                                             # Define <USER>.
                  imports = [
                    ./home.nix
                    catppuccin.homeModules.catppuccin
                  ];
                };
              };
            };
          }
          {
            environment.systemPackages = [ alejandra.defaultPackage.${system} ];
          }
        ];
      };
    };

    homeConfigurations = {
      "arborodin@idofront" = home-manager.lib.homeManagerConfiguration {  # Define <USER@HOST>.
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        extraSpecialArgs = { inherit inputs; };
        modules = [
          ./home.nix
          catppuccin.homeModules.catppuccin
        ];
      };
    };
  };
}
