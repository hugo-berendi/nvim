# Example integration into a system flake or Home Manager.
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvim-config = {
      url = "github:hugo-berendi/nvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, home-manager, nvim-config, ... }:
    let
      system = "x86_64-linux";
      editor = nvim-config.packages.${system}.default;
      homeModule = {
        home.stateVersion = "26.11";
        home.packages = [ editor ];
      };
    in
    {
      nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          home-manager.nixosModules.home-manager
          {
            users.users.myuser.isNormalUser = true;
            home-manager.useGlobalPkgs = true;
            home-manager.users.myuser = {
              imports = [ homeModule ];
              programs.neovim.enable = false;
            };
          }
        ];
      };

      homeConfigurations.myuser = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${system};
        modules = [
          homeModule
          {
            home.username = "myuser";
            home.homeDirectory = "/home/myuser";

            programs.zsh = {
              enable = true;
              shellAliases = {
                vim = "${editor}/bin/nvim";
                vi = "${editor}/bin/nvim";
              };
            };
          }
        ];
      };
    };
}
