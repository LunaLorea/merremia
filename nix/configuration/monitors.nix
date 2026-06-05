{
  config,
  lib,
  ...
}:
let
  cfg = config.merremia.config.monitors;
  inherit (lib)
    types
    mkOption
    mkEnableOption
    ;
in
{
  options.merremia.config.monitors = mkOption {
    type = types.listOf (
      types.submodule (
        { ... }:
        {
          options = {
            name = mkOption {
              description = "The output name of the monitor.";
              type = types.str;
              default = "*";
            };
            scale = mkOption {
              description = "Overall scale of the shell on this monitor.";
              type = types.float;
              default = 1.0;
            };
          };
        }
      )
    );
    default = {
      "*" = [ ];
    };
  };

  config = {
    merremia.config.monitors = [
      {
        name = "*";
        scale = lib.mkDefault 1.0;
      }
    ];
  };
}
