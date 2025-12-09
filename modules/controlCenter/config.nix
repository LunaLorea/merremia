{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.merremia.modules.controlCenter;
  inherit
    (lib)
    mkOption
    types
    ;
in {
  options.merremia.modules.controlCenter = {
    enable = mkOption {
      description = "Enables the control center module.";
      type = types.bool;
      default = true;
    };

    extraConfig = mkOption {
      description = "Text to be added at the end of the control conter config singleton.";
      type = types.str;
      default = "";
    };

    configFile = mkOption {
      description = "The qml config file for the control center module.";
      type = lib.types.path;
      default = let
        submoduleConfigurations = submodules:
          lib.mapAttrsToList (name: attrs: ''
            ${name}: {
              enable: ${toString attrs.enable},
            }
          '')
          submodules;
      in
        pkgs.writeTextFile {
          name = "Config.qml";
          text = ''
            pragma Singleton

            import QTQuick

            Singleton {
              id: root

              property var subModules: {
                ${lib.concatStringsSep "\n    " (submoduleConfigurations cfg.submodules)}
              }


              ${cfg.extraConfig}
            }
          '';
        };
    };
  };
}
