{
  config,
  lib,
  pkgs,
  merremia,
  ...
}:
let
  cfg = config.merremia.colors;

  inherit (lib)
    mkOption
    types
    ;

  themes = {
    "merremia-dark" = merremia.lib.importBase16.fromFile ../../colorschemes/merremia-dark.yaml;
    "merremia-light" = merremia.lib.importBase16.fromFile ../../colorschemes/merremia-light.yaml;
  };

  colorType = types.str // {
    check = x: (lib.match "#[0-9a-fA-F]{2}{3}|[0-9a-fA-F]{3}" x) != null;
  };

  schemeSubmodule =
    let
      md = cfg.themes.merremia-dark;
      mdt = "merremia.config.colors.themes.merremia-dark";
      mkColorOption =
        section: name: extraDesc:
        mkOption {
          type = colorType;
          description = "The ${name} ${section} color.${if extraDesc == "" then "" else ("\n" + extraDesc)}";
          default = md.section.name;
          defaultText = mdt + "." + section + "." + name;
        };
    in
    {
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
in
{
  options.merremia.colors = {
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
  };

  config.merremia.colors = {
    themes = themes;
  };
}
