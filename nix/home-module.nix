{
  pkgs,
  lib,
  config,
  ...
}: let
  cfg = config.merremia;
  inherit
    (lib)
    mkIf
    ;
in {
  imports = [./commons.nix];

  systemd.user.services.merremia = mkIf cfg.systemd.enable {
    Unit = {
      Description = "merremia shell";
      Documentation = ["https://codeberg.org/lunalore/Merremia"];
      PartOf = [cfg.systemd.target];
      After = [cfg.systemd.target];
    };

    Service = {
    };
  };
}
