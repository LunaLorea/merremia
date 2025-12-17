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
  inherit (builtins)
    elemAt filter;
  # from nixpkgs
  mapListToAttrs = f: l: lib.listToAttrs (map f l);
  # from https://github.com/arcnmx/nixexprs/tree/master
  fromYaml = lib: yaml:
    with lib; let
      stripLine = line: elemAt (builtins.match "([^#]*)(#.*|)" line) 0;
      usefulLine = line: builtins.match "[ \\t]*" line == null;
      parseString = token: let
        match = builtins.match ''([^"]+|"([^"]*)" *)'' token;
      in
        if match == null
        then throw ''YAML string parse failed: "${token}"''
        else if elemAt match 1 != null
        then elemAt match 1
        else elemAt match 0;
      attrLine = line: let
        match = builtins.match "([^ :]+): *(.*?) *" line;
      in
        if match == null
        then throw ''YAML parse failed: "${line}"''
        else nameValuePair (elemAt match 0) (parseString (elemAt match 1));
      lines = splitString "\n" yaml;
      lines' = map stripLine lines;
      lines'' = filter usefulLine lines';
    in
      mapListToAttrs attrLine lines'';

  importBase16 = input: let
    importAttr = fromYaml lib input;
  in
    with importAttr; {
      background = {
        primary = lib.mkDefault ("#" + base00);
        secondary = lib.mkDefault ("#" + base01);
        tertiary = lib.mkDefault ("#" + base07);
        selection = lib.mkDefault ("#" + base02);
        highlight = lib.mkDefault ("#" + base03);
      };
      foreground = {
        primary = lib.mkDefault ("#" + base05);
        secondary = lib.mkDefault ("#" + base04);
        tertiary = lib.mkDefault ("#" + base06);
      };
      accent = {
        orange = lib.mkDefault ("#" + base08);
        yellow = lib.mkDefault ("#" + base09);
        green = lib.mkDefault ("#" + base0A);
        turquoise = lib.mkDefault ("#" + base0B);
        aqua = lib.mkDefault ("#" + base0C);
        purple = lib.mkDefault ("#" + base0D);
        pink = lib.mkDefault ("#" + base0E);
        lightred = lib.mkDefault ("#" + base0F);
      };
    };

  themes = {
    "merremia-dark" = importBase16 (builtins.readFile ../colorschemes/merremia-dark.yaml);
    "merremia-light" = importBase16 (builtins.readFile ../colorschemes/merremia-light.yaml);
    
  };
  colorType =
    types.str
    // {
      check = x: (lib.match "#[0-9a-fA-F]{2}{3}|[0-9a-fA-F]{3}" x) != null;
    };

  schemeSubmodule = builtins.trace "test2" ({...}: let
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
  });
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

            property color bgPrimary: "${cs.background.primary}"
            property color bgSecondary: "${cs.background.secondary}"
            property color bgTertiary: "${cs.background.tertiary}"
            property color bgSelection: "${cs.background.selection}"
            property color bgHighlight: "${cs.background.highlight}"

            property color fgPrimary: "${cs.foreground.primary}"
            property color fgSecondary: "${cs.foreground.secondary}"
            property color fgTertiary: "${cs.foreground.tertiary}"

            property color accOrange: "${cs.accent.orange}"
            property color accYellow: "${cs.accent.yellow}"
            property color accGreen: "${cs.accent.green}"
            property color accTurqouise: "${cs.accent.turquoise}"
            property color accAqua: "${cs.accent.aqua}"
            property color accPurple: "${cs.accent.purple}"
            property color accPink: "${cs.accent.pink}"
            property color accLightred: "${cs.accent.lightred}"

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
