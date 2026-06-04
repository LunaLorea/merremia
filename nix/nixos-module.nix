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
          buildCommand = ''
            mkdir $out
            cp ${configFile} $out/config.json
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
