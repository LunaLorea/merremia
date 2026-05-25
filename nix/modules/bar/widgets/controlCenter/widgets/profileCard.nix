{
  lib,
  config,
  ...
}: let
  cfg = config.merremia.modules.bar.widgets.controlCenter.widgets.profileCard;
  inherit
    (lib)
    mkOption
    types
    ;
in {
  options.merremia.modules.bar.widgets.controlCenter.widgets.profileCard = {
    template = mkOption {
      description = "A string describing the way the profile greeter is displayed. Possible variables are {user} and {hostname}.";
      default = "{user}@{hostname}";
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
}
