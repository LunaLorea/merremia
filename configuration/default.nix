{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.merremia.config;
  inherit
    (lib)
    mkOption
    types
    ;
  mkQmlListFromList = list:
    if list == []
    then ""
    else ''"${lib.strings.concatStringsSep "\",\n          \"" list}"'';

  mkMonitorsList = name: attrs: ''
    {
          "name": "${name}",
          "scale": ${lib.strings.floatToString attrs.scale},
        }'';
  settingsText = ''
    pragma Singleton

    import Quickshell
    import QtQuick
    import qs.Commons

    Singleton {
      id: root

      property string shellName: "quickBar"

      // --- System information
      property string userName: "placeholder"
      property string hostName: "placeholder"

      // --- bar settings
      property var bar: {
        "backgroundOpacity": {
          "bar": 1.0,
          "section": 0.0,
          "widgetSeparator": 1.0,
        },
        "capsule": false,
        "floating": false,
      }

      // --- monitors
      property list<var> monitors: [
        ${lib.strings.concatStringsSep ",\n    " (lib.mapAttrsToList mkMonitorsList cfg.monitors)}
      ]


      // --- Clock Settings
      property string clockFormat: "HH:MM"


      signal settingsLoaded

      Component.onCompleted: {
        Logger.log("Settings", "Settings loaded")
        settingsLoaded()
      }
      // --- Persistant Files
      property string cacheDir: Quickshell.env("HOME") + "/.cache" + "/" + shellName + "/"
    }
  '';
in {
  options.merremia.config = {
    configFile = mkOption {
      type = types.path;
      visible = false;
      default = pkgs.writeTextFile {
        name = "config.qml";
        text = settingsText;
      };
    };
  };
  imports = [
    ./colors.nix
    ./monitors.nix
  ];
}
