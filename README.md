# Merremia
[![Static Badge](https://img.shields.io/badge/lorea.dev-origin-green?logo=forgejo)
](https://git.lorea.dev/luna/Merremia) [![Static Badge](https://img.shields.io/badge/codeberg-mirror-blue?logo=codeberg)](https://codeberg.org/lunalorea/Merremia) [![Static Badge](https://img.shields.io/badge/github-mirror-blue?logo=github)
](https://github.com/LunaLorea/merremia) <br>
System shell based on quickshell and configured using nix options.

## Getting Started
Add required input 
```nix
merremia = {
  url = "git+https://git.lorea.dev/luna/merremia.git";
};
```
and enable the module
```nix
modules = [ merremia.nixosModules.default ]; # Imports the merremia nix config, gives access to the merremia options.
```

#### Example flake:
```nix
{
  description = "NixOS configuration with Merremia";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    merremia = {
      url = "git+https://git.lorea.dev/luna/merremia.git";
      inputs.nixpkgs.follows = "nixpkgs"; # Make sure dependencies are not installed twice by using the same version of nixpkgs. Lowers reproducabillity, by bugs try without this option.
    };
  };

  outputs = inputs@{ self, nixpkgs, ... }: {
    nixosConfigurations.awesomebox = nixpkgs.lib.nixosSystem {
      modules = [
        merremia.nixosModules.default
        # ... other modules
        ./
      ];
    };
  };
}
```

After this enable Merremia in your nixos config like this:
```nix
merremia = {
  enable = true; # Enables the quickshell config
  systemd.enable = true; # Enables the systemd user service that automatically starts the shell.
};
```
## Configuration
Find the most important options [here](docs/configuration.md)
## Development
Clone repository:
```console
git clone ssh://git@git.lorea.dev:23/luna/Merremia.git
```
#### Active development:
If you run
```console
nix develop
```
inside the repository, then this will link everything into .dev and run quickshell from there. This allows you to edit the symlinks within .dev and get live updates through quickshell.
#### Testing in your system config:
Make sure your System config is set up according to the [Getting Started](#getting-started) section.
Change the url in your flake from
```nix
merremia = {
  url = "git+https://git.lorea.dev/luna/merremia.git";
};
```
to
```nix
merremia = {
  #url = "git+https://codeberg.org/lunalorea/Merremia?ref=main";
  url = "path:</absolute/path/to/repository>";
};
```
Make  sure the path points to the root directory of this repository and rebuild.
