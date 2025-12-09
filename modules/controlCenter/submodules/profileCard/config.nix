{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.merremia.modules.controlCenter.submodules.profileCard;
  inherit
    (lib)
    mkOption
    types
    ;
in {
  options.merremia.modules.controlCenter.submodules.profileCard = {
    enable = mkOption {
      description = "Enable the profile card submodule for the control center.";
      type = types.bool;
      default = true;
    };

    profileName = mkOption {
      description = "The name to be displayed in the Profile Card. You can use sh environment variables like $USER or $HOSTNAME.";
      type = types.str;
      default = "$USER@$HOSTNAME";
    };

    profilePicture = {
      enable = mkOption {
        description = "Enable the profile picture in the profile card.";
        type = types.bool;
        default = false;
      };
      path = mkOption {
        description = "Path to the to be used profile picture. Defaults to a placeholder graphic.";
        type = types.path;
        default = ./profilePicturePlaceholder.png;
      };
    };

    extraConfig = mkOption {
      description = "Text to be added at the and of the config singleton for the profile card.";
      type = types.str;
      default = "";
    };

    configFile = mkOption {
      description = "The qml config file for the profile card submodule.";
      type = types.path;
      defaultText = "Generated File";
      default = pkgs.writeTextFile {
        name = "Config.qml";
        text = ''
          pragma Singleton

          import QtQuick

          Singleton {
            id: root

            property string profileName: "${cfg.profileName}"

            property var profilePicture: {
              enable: "${cfg.profilePicture.enable}",
              path: "${cfg.profilePicture.path}",
            }

            ${cfg.extraConfig}
          }
        '';
      };
    };
  };
}
