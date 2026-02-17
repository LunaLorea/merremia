{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.merremia.config.colors;

  inherit
    (lib)
    mkOption
    types
    ;

  inherit (import ../lib {lib = lib;}) importBase16;

  themes = {
    "merremia-dark" = config.merremia.lib.importBase16.fromFile ../colorschemes/merremia-dark.yaml;
    "merremia-light" = config.merremia.lib.importBase16.fromFile ../colorschemes/merremia-light.yaml;
  };

  colorType =
    types.str
    // {
      check = x: (lib.match "#[0-9a-fA-F]{2}{3}|[0-9a-fA-F]{3}" x) != null;
    };

  schemeSubmodule = let
    md = cfg.themes.merremia-dark;
    mdt = "merremia.config.colors.themes.merremia-dark";
    mkColorOption = section: name: extraDesc:
      mkOption {
        type = colorType;
        description = "The ${name} ${section} color.${
          if extraDesc == ""
          then ""
          else ("\n" + extraDesc)
        }";
        default = md.section.name;
        defaultText = mdt + "." + section + "." + name;
      };
  in {
    options = {
      background = {
        primary = mkColorOption "background" "primary" "Used e.g. for the panel background.";
        secondary = mkColorOption "background" "secondary" "Used e.g. for the bar background.";
        tertiary = mkColorOption "background" "tertiary" "Rarely used.";
        selection = mkColorOption "background" "selection" "Used e.g. for showing a selected element.";
        highlight = mkColorOption "background" "highlight" "Used e.g. when hovering over a button.";
      };
      foreground = {
        primary = mkColorOption "foreground" "primary" "Used mainly for text.";
        secondary = mkColorOption "foreground" "secondary" "Used e.g. for titles.";
        tertiary = mkColorOption "foreground" "tertiary" "Rarely used.";
      };
      accent = {
        orange = mkColorOption "accent" "orange" "";
        yellow = mkColorOption "accent" "yellow" "";
        green = mkColorOption "accent" "green" "";
        turquoise = mkColorOption "accent" "turquoise" "";
        aqua = mkColorOption "accent" "aqua" "";
        purple = mkColorOption "accent" "purple" "";
        pink = mkColorOption "accent" "pink" "";
        lightred = mkColorOption "accent" "lightred" "";
      };
    };
  };
in {
  options.merremia.config.colors = {
    # The chosen colortheme. defaults to the
    colortheme = mkOption {
      type = types.submodule schemeSubmodule;
      description = "The base Colortheme to be used";
      default = cfg.themes.merremia-dark;
      defaultText = "merremia.config.colors.themes.merremia-dark";
    };
    themes = mkOption {
      type = types.attrsOf (types.submodule schemeSubmodule);
      default = themes;
      defaultText = ''
        merremia-dark = {...};
        merremia-light = {...};
      '';
    };
    colorQml = let
      cs = cfg.colortheme;
      qmlColors = pkgs.writeTextFile {
        name = "Colors.qml";
        text = ''
          pragma Singleton

          import Quickshell
          import QtQuick

          Singleton {
            id: root

            property color bgPrimary: "${cs.background.primary}"    // base00
            property color bgSecondary: "${cs.background.secondary}"  // base01
            property color bgTertiary: "${cs.background.tertiary}"   // base07
            property color bgSelection: "${cs.background.selection}"  // base02
            property color bgHighlight: "${cs.background.highlight}"  // base03

            property color fgPrimary: "${cs.foreground.primary}"    // base05
            property color fgSecondary: "${cs.foreground.secondary}"  // base04
            property color fgTertiary: "${cs.foreground.tertiary}"   // base06

            property color accOrange: "${cs.accent.orange}"    // base08
            property color accYellow: "${cs.accent.yellow}"    // base09
            property color accGreen: "${cs.accent.green}"     // base0A
            property color accTurqouise: "${cs.accent.turquoise}" // base0B
            property color accAqua: "${cs.accent.aqua}"      // base0C
            property color accPurple: "${cs.accent.purple}"    // base0D
            property color accPink: "${cs.accent.pink}"      // base0E
            property color accLightred: "${cs.accent.lightred}"  // base0F

            // --- Key Colors:
            property color mPrimary: "#c7a1d8"
            property color mOnPrimary: "#1a151f"

            property color mSecondary: "#a984c4"
            property color mOnSecondary: "#f3edf7"

            property color mTertiary: "#e0b7c9"
            property color mOnTertiary: "#20161f"


            // --- Utility Colors:
            property color mError: "#e9899d"
            property color mOnError: "#1e1418"

            property color mWarning: "#f6c177"
            property color mOnWarning: "#0e0e43"

            property color mGreen: "#8bd5ca"


            // --- Surface Colors:
            property color mSurface: "#1c1822"
            property color mOnSurface: "#e9e4f0"

            property color mSurfaceVariant: "#262130"
            property color mOnSurfaceVariant: "#a79ab0"

            property color mOutline: "#3f374f"
            property color mShadow: "#120f18"

            property color transparent: "transparent"
          }
        '';
      };
    in
      mkOption {
        type = types.path;
        visible = false;
        default = qmlColors;
      };
  };

  config.merremia.config.colors = {
    themes = themes;
  };
}
