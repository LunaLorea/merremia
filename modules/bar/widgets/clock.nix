{
  lib,
  config,
  ...
}: let
  cfg = config.merremia.modules.bar.widgets.clock;
  inherit
    (lib)
    mkIf
    mkOption
    types
    ;
in {
  options.merremia.modules.bar.widgets.clock = {
    template = mkOption {
      description = "A string describing the way the clock is displayed. Text inside {} will be replaced according to https://doc.qt.io/qt-6/qml-qtqml-qt.html#formatDateTime-method.";
      default = "{hh}:{mm}";
      type = types.str;
    };
    tooltipTemplate = mkOption {
      description = "A string describing the way the clock tooltip is displayed. Text inside {} will be replaced according to https://doc.qt.io/qt-6/qml-qtqml-qt.html#formatDateTime-method.";
      default = "Today is {dddd} {dd}.{MM}.{yy}";
      type = types.str;
    };
    configString = mkOption {
      type = types.str;
      visible = false;
      default = ''
        template: "${cfg.template}",
        tooltipTemplate: "${cfg.tooltipTemplate}",
      '';
    };
  };
}
