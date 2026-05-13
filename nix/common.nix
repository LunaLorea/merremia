{
  pkgs,
  config,
  lib,
  ...
}: let
  cfg = config.merremia;
  inherit
    (lib)
    mkIf
    mkOption
    mkEnableOption
    ;
in {
  options.merremia = {
    enable = mkEnableOption "Merremia Shell";
    quickshell = {
      package = mkOption {
        type = lib.types.package;
        default = pkgs.quickshell;
        description = "The quickshell package used to run the Merremia shell";
      };
    };
    package = mkOption {
      type = lib.types.package;
      description = "The merremia package to use.";
    };
    systemd = {
      enable = mkEnableOption "Merremia systemd service";
      target = mkOption {
        type = lib.types.str;
        default = "graphical-session.target";
        example = "hyperland-session.target";
        description = ''
          The systemd target that will automatically start quickshell.


          If you set this to a WM-specific target, make sure that systemd integration for that WM is enabled (e.g. `wayland.windowManager.hyprland.systemd.enable`). **This is typically true by default**.
        '';
      };
    };
  };

  imports = [
    ../configuration
    ../modules
  ];

  config = mkIf cfg.enable {
    environment.systemPackages = [cfg.quickshell.package pkgs.upower];
    systemd.user.services.merremia = mkIf cfg.systemd.enable {
      enable = true;

      description = "merremia shell";
      documentation = ["https://codeberg.org/lunalore/Merremia"];
      after = [cfg.systemd.target];
      wantedBy = [cfg.systemd.target];

      path = [
        pkgs.networkmanager
      ];

      serviceConfig = {
        Type = "simple";
        ExecStart = (lib.getExe cfg.quickshell.package) + " -p ${config.merremia.package}/bin";
        Restart = "on-failure";
      };

      restartIfChanged = true;
    };
  };
}
