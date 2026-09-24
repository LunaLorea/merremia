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
    ;
in
{
  imports = [ ./common.nix ];

  home.packages = [
    (config.merremia.packages.bar.override { quickshell = config.merremia.quickshell.package; })
    (config.merremia.packages.wallpaper.override { quickshell = config.merremia.quickshell.package; })
  ];

  systemd.user.services.merremia = mkIf cfg.systemd.enable {
    Unit = {
      Description = "merremia shell";
      Documentation = [ "https://codeberg.org/lunalore/Merremia" ];
      PartOf = [ config.wayland.systemd.target ];
      After = [ config.wayland.systemd.target ];
      X-Restart-Triggers = [ cfg.configDir ];
    };
    Service = {
      Environment = [
        "MERREMIA_CONFIG_DIR=${cfg.configDir}"
      ];
      ExecStart = lib.getExe (
        config.merremia.packages.bar.override { quickshell = config.merremia.quickshell.package; }
      );
      Restart = "on-failure";
    };
    Install.WantedBy = [ config.wayland.systemd.target ];
  };
}
