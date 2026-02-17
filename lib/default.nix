{lib, ...}: rec {
  fromYaml = import ./fromYaml.nix lib;
  readYaml = file: fromYaml (builtins.readFile file);

  importBase16FromAttrs = import ./importBase16FromAttrs.nix lib;
  importBase16FromStr = import ./importBase16FromStr.nix lib fromYaml;
  importBase16FromFile = file: importBase16FromStr (builtins.readFile file);
}
