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
  };
}
