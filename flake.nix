{
  description = "Merremia";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    systems.url = "github:nix-systems/default";
  };

  outputs =
    {
      self,
      nixpkgs,
      systems,
      ...
    }@inputs:
    let
      eachSystem = nixpkgs.lib.genAttrs (import systems);
    in
    {
      packages = eachSystem (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        rec {
          default = bar;
          bar = pkgs.callPackage ./bar/package.nix { };
          wallpaper = pkgs.callPackage ./wallpaper/package.nix { };
        }
      );

      nixosModules = rec {
        Merremia =
          {
            lib,
            pkgs,
            ...
          }:
          {
            imports = [ ./nix/nixos-module.nix ];
            merremia.packages.bar = lib.mkDefault self.packages.${pkgs.stdenv.hostPlatform.system}.default;
            merremia.packages.wallpaper =
              lib.mkDefault
                self.packages.${pkgs.stdenv.hostPlatform.system}.wallpaper;
          };
        default = Merremia;
      };

      homeModules = rec {
        Merremia =
          {
            lib,
            pkgs,
            ...
          }:
          {
            imports = [ ./nix/home-module.nix ];
            merremia.packages.bar = lib.mkDefault self.packages.${pkgs.stdenv.hostPlatform.system}.default;
            merremia.packages.wallpaper =
              lib.mkDefault
                self.packages.${pkgs.stdenv.hostPlatform.system}.wallpaper;
          };
        default = Merremia;
      };

      devShells = eachSystem (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.callPackage ./nix/shell.nix { };
        }
      );

      lib = import ./lib { lib = nixpkgs.lib; };
    };
}
