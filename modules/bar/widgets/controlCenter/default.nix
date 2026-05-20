{
  lib,
  config,
  ...
}: let
  cfg = config.merremia.modules.bar.widgets.controlCenter;
  inherit
    (lib)
    mkOption
    types
    ;
in {
  imports = [
    ./widgets/profileCard.nix
  ];
  options.merremia.modules.bar.widgets.controlCenter = {
    configString = mkOption {
      type = types.str;
      visible = false;
      default = ''
        "widgets": {
            "profileCard": {
                ${cfg.widgets.profileCard.configString}
            },
        },
      '';
    };
  };
}
