{
  lib,
  config,
}: let
  inherit
    (lib)
    types
    mkOption
    ;
in {
  options.merremia.settings = {
    monitors = mkOption {
      type = types.attrsOf (types.submodule ({...}: {
        scale = mkOption {
          description = "Setting the shell scale for a specific monitor.";
          type = types.float;
          default = 1.0;
        };
      }));
      default = {
        "*" = {};
      };
    };
  };
}
