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
    configString = mkOption {
      type = types.str;
      visible = false;
      default = ''
        template: "${cfg.template}",
      '';
    };
  };
  config = {
    services.upower.enable = mkIf cfg.enable true;
  };
}
