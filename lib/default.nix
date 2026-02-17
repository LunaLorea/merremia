{lib, ...}: rec {
  fromYaml = import ./fromYaml.nix lib;
  readYaml = file: fromYaml (builtins.readFile file);

  importBase16 = {
    fromAttrs = import ./importBase16FromAttrs.nix lib;
    fromStr = import ./importBase16FromStr.nix lib fromYaml;
    fromFile = file: importBase16.fromStr (builtins.readFile file);
  };
}
