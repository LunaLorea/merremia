{lib, ...}: let
  inherit
    (lib)
    mkIf
    mkOption
    types
    ;
in {
  options.merremia.modules.bar.widgets.controlCenter = {
    configString = mkOption {
      type = types.str;
      visible = false;
      default = ''
      '';
    };
  };
}
