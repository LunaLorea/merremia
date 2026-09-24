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
    mkOption
    types
    ;
in
{
  imports = [ ./common.nix ];
  options.merremia = {
    modules.bar.widgets.battery.enable = mkOption {
      description = "Enable upower battery widget. Needed to install and enable upower.";
      default = true;
      type = types.bool;
    };
  };
  config = {
    services.upower.enable = mkIf cfg.modules.bar.widgets.battery.enable true;

    environment.systemPackages = [
      config.merremia.packages.bar.override
      { quickshell = config.merremia.quickshell.package; }
      config.merremia.packages.wallpaper.override
      { quickshell = config.merremia.quickshell.package; }
    ];

    systemd.user.services.merremia = mkIf cfg.systemd.enable {
      enable = false;

      description = "merremia shell";
      documentation = [ "https://codeberg.org/lunalore/Merremia" ];
      after = [ cfg.systemd.target ];
      wantedBy = [ cfg.systemd.target ];

      path = [
        pkgs.networkmanager
      ];

      environment = {
        MERREMIA_CONFIG_DIR = cfg.configDir;
      };

      serviceConfig = {
        Type = "simple";
        ExecStart = lib.getExe (
          config.merremia.packages.bar.override { quickshell = config.merremia.quickshell.package; }
        );
        Restart = "on-failure";
      };

      restartIfChanged = true;
    };
  };
}
