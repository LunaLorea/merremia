{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.merremia.modules.bar.widgets.battery;
  inherit
    (lib)
    mkIf
    mkOption
    types
    ;
in {
  options.merremia.modules.bar.widgets.battery = {
    enable = mkOption {
      description = "Enable upower battery widget. Needed to install and enable upower.";
      default = true;
      type = types.bool;
    };
    template = mkOption {
      description = "A string describing the way the battery status is displayed. Possible variables are: $percent, $icon";
      default = "$icon $percent%";
      type = types.str;
    };
    powerController = mkOption {
      description = "This is the application that opens when you click on the battery status button";
      default = pkgs.auto-cpufreq;
      type = types.package;
    };
    configString = mkOption {
      type = types.str;
      visible = false;
      default = ''
        template: "${cfg.template}",
        powerController: "${lib.getBin cfg.powerController}"
      '';
    };
  };
  config = {
    environment.systemPackages = [cfg.powerController];
    services.upower.enable = mkIf cfg.enable true;
  };
}
