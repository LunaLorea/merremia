{
  lib,
  pkgs,
  ...
}:
{
  options.merremia.modules.wallpaper = {
    image = lib.mkOption {
      type = lib.types.path;
      default = pkgs.fetchurl {
        url = "https://github.com/Narmis-E/onedark-wallpapers/blob/main/minimal/od_error.png?raw=true";
        hash = "sha256-OItnngkLB8TPUtbiq4UHydcqIlOPGR59GZwxwiBA3ps=";
      };
    };
  };
}
