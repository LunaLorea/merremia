{
  config,
  lib,
  ...
}: let
  cfg = config.merremia.config.monitors;
  inherit
    (lib)
    types
    mkOption
    mkEnableOption
    ;
in {
  options.merremia.config.monitors = mkOption {
    type = types.attrsOf (types.submodule ({...}: {
      options = {
        scale = mkOption {
          description = "Overall scale of the shell on this monitor.";
          type = types.float;
          default = 1.0;
        };
      };
    }));
    default = {"*" = {};};
  };
  
  config = {
    merremia.config.monitors = {
      "*" = {
        scale = lib.mkDefault 1.0;
      };
    };
  };
}
