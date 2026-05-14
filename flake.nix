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
        default = import ./merremia/package.nix {
          inherit pkgs;
          lib = pkgs.lib;
        };
      }
    );

    nixosModules = rec {
      Merremia = {
        lib,
        pkgs,
        ...
      }: {
        imports = [./nix/nixos-module.nix];
        merremia.package =
          lib.mkDefault
          self.packages.${pkgs.stdenv.hostPlatform.system}.default;
      };
      default = Merremia;
    };

    homeModules = rec {
      Merremia = {
        lib,
        pkgs,
        ...
      }: {
        imports = [./nix/home-module.nix];
        merremia.package =
          lib.mkDefault
          self.packages.${pkgs.stdenv.hostPlatform.system}.default;
      };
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
