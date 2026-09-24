{
  pkgs,
  config,
  lib,
  ...
}:
let
  cfg = config.merremia;
  inherit (lib)
    mkIf
    mkOption
    mkEnableOption
    types
    ;
in
{
  options.merremia = {
    enable = mkEnableOption "Merremia Shell";
    quickshell = {
      package = mkOption {
        type = lib.types.package;
        default = pkgs.quickshell;
        description = "The quickshell package used to run the Merremia shell";
      };
    };
    packages = {
      bar = mkOption {
        type = lib.types.package;
        description = "The merremia package to use.";
      };
      wallpaper = mkOption {
        type = lib.types.package;
        description = "The merremia package to use.";
      };
    };
    systemd = {
      enable = mkEnableOption "Merremia systemd service";
      target = mkOption {
        type = lib.types.str;
        default = "graphical-session.target";
        example = "hyperland-session.target";
        description = ''
          The systemd target that will automatically start quickshell.


          If you set this to a WM-specific target, make sure that systemd integration for that WM is enabled (e.g. `wayland.windowManager.hyprland.systemd.enable`). **This is typically true by default**.
        '';
      };
    };
    configDir = mkOption {
      type = types.path;
      default =
        let
          name = "configDir";
          configFile = pkgs.writeTextFile {
            name = "config.json";
            text = lib.toJSON (cfg.config // cfg.modules);
          };
          colorFile = pkgs.writeTextFile {
            name = "colors.json";
            text = (
              let
                theme = cfg.colors.colortheme;
              in
              lib.toJSON {
                bgPrimary = theme.background.primary;
                bgSecondary = theme.background.secondary;
                bgTertiary = theme.background.tertiary;
                bgSelection = theme.background.selection;
                bgHighlight = theme.background.highlight;

                fgPrimary = theme.foreground.primary;
                fgSecondary = theme.foreground.secondary;
                fgTertiary = theme.foreground.tertiary;

                accOrange = theme.accent.orange;
                accYellow = theme.accent.yellow;
                accGreen = theme.accent.green;
                accTurqouise = theme.accent.turquoise;
                accAqua = theme.accent.aqua;
                accPurple = theme.accent.purple;
                accPink = theme.accent.pink;
                accLightred = theme.accent.lightred;

                transparent = "transparent";
              }
            );
          };
          buildCommand = ''
            mkdir $out
            cp ${configFile} $out/config.json
            cat ${configFile}
            cp ${colorFile} $out/colors.json
          '';
        in
        pkgs.runCommand name { } buildCommand;
    };

  };

  imports = [
    ./configuration
    ./modules
  ];

  config = mkIf cfg.enable {
  };
}
