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
        ${config.merremia.modules.bar.configString}
      }

      // --- monitors
      property list<var> monitors: [
        ${lib.strings.concatStringsSep ",\n    " (lib.mapAttrsToList mkMonitorsList cfg.monitors)}
      ]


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
    configDir = mkOption {
      type = types.path;
      visible = false;
      default = let
        name = "configDir";
        colors = cfg.colors.colorQml;
        configFile = pkgs.writeTextFile {
          name = "Config.qml";
          text = settingsText;
        };
        buildCommand = ''
          mkdir $out
          cp ${configFile} $out/Config.qml
          cp ${colors} $out/Colors.qml
        '';
      in
        pkgs.runCommand name {} buildCommand;
    };
  };
  imports = [
    ./colors.nix
    ./monitors.nix
  ];
}
