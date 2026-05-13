{
  description = "Merremia";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    systems.url = "github:nix-systems/default";
  };

  outputs = {
    self,
    nixpkgs,
    systems,
    ...
  } @ inputs: let
    eachSystem = nixpkgs.lib.genAttrs (import systems);
  in {
    packages = eachSystem (
      system: let
        pkgs = nixpkgs.legacyPackages.${system};
      in {
        default = import ./nix/build/merremia.nix {inherit pkgs;};
      }
    );

    nixosModules = rec {
      Merremia = ./nix/nixos.nix;
      default = Merremia;
    };

    devShells = eachSystem (
      system: let
        pkgs = nixpkgs.legacyPackages.${system};
      in {
        default = pkgs.callPackage ./nix/shell.nix {};
      }
    );

    lib = import ./lib {lib = nixpkgs.lib;};
  };
}
