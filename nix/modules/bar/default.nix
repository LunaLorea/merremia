{
  lib,
  config,
  ...
}: let
  cfg = config.merremia.modules.bar;
  inherit
    (lib)
    mkOption
    mkEnableOption
    mkDefault
    types
    ;
in {
  imports = [
    ./widgets/battery.nix
    ./widgets/controlCenter
    ./widgets/clock.nix
  ];

  options.merremia.modules.bar = {
    enable = mkOption {
      description = "Enable the bar module.";
      type = types.bool;
      default = true;
    };
    style = {
      backgroundOpacity = {
        bar = mkOption {
          description = "Change the background opacity for the entire bar background.";
          type = types.float;
          default = 1.0;
        };
        section = mkOption {
          description = "Change the background opacity for tho sections (left/middle/right) background.";
          type = types.float;
          default = 0.0;
        };
      };
      floating = mkOption {
        description = "Set to true if you want the bar to float.";
        type = types.bool;
        default = false;
      };
    };

    autoHide = {
      enable = mkOption {
        description = "Enable autohiding of the bar";
        type = types.bool;
        default = false;
      };
      timer = mkOption {
        description = "Delay until bar is hidden in ms.";
        type = types.float;
        default = 200.0;
      };
      takeupSpace = mkOption {
        description = "Wether the bar should take up space when shown. Only has an effect if autoHide is enabled.";
        type = types.bool;
        default = false;
      };
    };
    monitors = mkOption {
      description = "Set options for specific monitors, to change default values use \"*\"";
      example = ''
        merremia.modules.bar.monitors = {
          "*" = {
            enable = false;
          };
          "DP-1" = {
            enable = true;
          };
        };
      '';
      type = types.attrsOf (
        lib.types.submodule (
          {...}: {
            options = {
              enable = mkOption {
                description = "Enables the bar for a specific monitor.";
                type = types.bool;
                default = true;
              };
              position = mkOption {
                description = "Where the bar is located for a specific monitor.";
                type = types.str;
                default = "top";
              };
              widgets = {
                widgetSeparator = mkOption {
                  #TODO
                  description = "(Not Implemented) Wether to enable separators between the widgets";
                  type = types.bool;
                  default = false;
                };
                left = mkOption {
                  description = "The widget to show on the left side of the bar.";
                  type = types.listOf lib.types.str;
                  default = [
                    "systemMonitor"
                    "workspaces"
                  ];
                };
                middle = mkOption {
                  description = "The widget to show in the middle of the bar.";
                  type = types.listOf lib.types.str;
                  default = ["clock"];
                };
                right = mkOption {
                  description = "The widget to show on the right side of the bar.";
                  type = types.listOf lib.types.str;
                  default = [
                    "pomodoro"
                    "battery"
                    "wifi"
                    "bluetooth"
                    "audio"
                    "controlCenter"
                  ];
                };
              };
            };
          }
        )
      );
      default = {
        "*" = {};
      };
    };
    configString = mkOption {
      type = types.str;
      visible = false;
      default = let
        mkQmlListFromList = list:
          if list == []
          then ""
          else ''"${lib.strings.concatStringsSep "\",\n          \"" list}"'';

        mkMonitorConfig = name: attrs: ''
          "${name}": {
                "showBar": ${lib.boolToString attrs.enable},
                "barPosition": "${attrs.position}",
                "barWidgets": {
                  "left": [
                    ${mkQmlListFromList attrs.widgets.left}
                  ],
                  "middle": [
                    ${mkQmlListFromList attrs.widgets.middle}
                  ],
                  "right": [
                    ${mkQmlListFromList attrs.widgets.right}
                  ]
                }
              },
        '';
      in ''
        "enable": ${lib.boolToString cfg.enable},
        "backgroundOpacity": {
          "bar": ${lib.strings.floatToString cfg.style.backgroundOpacity.bar},
          "section": ${lib.strings.floatToString cfg.style.backgroundOpacity.section},
          "widgetSeparator": 0.0,
        },
        "capsule": false,
        "floating": ${lib.boolToString cfg.style.floating},
        "autoHide": {
          "enable": ${lib.boolToString cfg.autoHide.enable},
          "timer": ${lib.strings.floatToString cfg.autoHide.timer},
          "takeupSpace": ${lib.boolToString cfg.autoHide.takeupSpace},
        },
        "monitors": {
          ${lib.strings.concatStringsSep "\n    " (lib.mapAttrsToList mkMonitorConfig cfg.monitors)}
        },
        "widgets": {
          "battery": {
            ${cfg.widgets.battery.configString}
          },
          "controlCenter": {
            ${cfg.widgets.controlCenter.configString}
          },
          "clock": {
            ${cfg.widgets.clock.configString}
          },
        }
      '';
    };
  };

  config = {
    merremia.modules.bar = {
      enable = mkDefault true;
      monitors = {
        "*" = {
          enable = mkDefault true;
          position = mkDefault "top";
          widgets = {
            left = mkDefault [
              "systemMonitor"
              "workspaces"
            ];
            middle = mkDefault [
              "clock"
            ];
            right = mkDefault [
              "pomodoro"
              "battery"
              "wifi"
              "bluetooth"
              "audio"
              "controlCenter"
            ];
          };
        };
      };
    };
  };
}
