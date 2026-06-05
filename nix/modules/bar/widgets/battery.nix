{
  lib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.merremia.modules.bar.widgets.battery;
  inherit (lib)
    mkIf
    mkOption
    types
    ;
in
{
  options.merremia.modules.bar.widgets.battery = {
    template = mkOption {
      description = "A string describing the way the battery status is displayed. Possible variables are: {percent}, {icon}, {state}, {time}, {timeState} and {health}.";
      default = "{icon} {percent}%";
      type = types.str;
    };
    tooltipTemplate = mkOption {
      description = "A string describing the way the battery tooltip is displayed. Possible variables are: {percent}, {icon}, {state}, {time}, {timeState} and {health}.";
      default = "Charge: {percent}%\n{state}\nTime to {timeState}: {time}";
      type = types.str;
    };
  };
}
