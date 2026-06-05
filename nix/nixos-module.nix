{
  pkgs,
  lib,
  config,
  ...
}:
let
  cfg = config.merremia;
  inherit (lib)
    mkIf
    ;
in
{
  imports = [ ./common.nix ];
  environment.systemPackages = [ cfg.quickshell.package ];
  systemd.user.services.merremia = mkIf cfg.systemd.enable {
    enable = true;

    description = "merremia shell";
    documentation = [ "https://codeberg.org/lunalore/Merremia" ];
    after = [ cfg.systemd.target ];
    wantedBy = [ cfg.systemd.target ];

    path = [
      pkgs.networkmanager
    ];

    environment = {
      MERREMIA_CONFIG_DIR =
        let
          name = "configDir";
          colors = cfg.config.colors.colorQml;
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
            cp ${colorFile} $out/colors.json
          '';
        in
        pkgs.runCommand name { } buildCommand;

    };

    serviceConfig = {
      Type = "simple";
      ExecStart = lib.getExe (
        config.merremia.package.override { quickshell = config.merremia.quickshell.package; }
      );
      Restart = "on-failure";
    };

    restartIfChanged = true;
  };
}
