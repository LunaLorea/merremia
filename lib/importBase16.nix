lib: fromYaml: input: let
  importAttr = fromYaml input;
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
  }
