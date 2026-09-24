{
  stdenvNoCC,
  lib,
  qt6,
  quickshell,
  coreutils,
  networkmanager,
  upower,
  writeTextFile,
}:
stdenvNoCC.mkDerivation {
  name = "merremia-wallpaper";
  src = ./src;
  nativeBuildInputs = [
    qt6.wrapQtAppsHook
  ];

  buildInputs = [
    qt6.qtbase
    qt6.qtmultimedia
    coreutils
  ];

  buildPhase = ''
    mkdir -p $out/share/merremia-wallpaper/Commons $out/bin
    cp $src/* $out/share/merremia-wallpaper -ur
    ln -s ${quickshell}/bin/qs $out/bin/merremia-wallpaper
  '';

  preFixup = ''
    qtWrapperArgs+=(
      --set-default QS_CONFIG_PATH "$out/share/merremia-wallpaper"
    )
  '';

  meta = {
    description = "A desktop shell for Wayland built with quickshell";
    homepage = "https://codeberg.org/lunalorea/Merremia";
    license = lib.licenses.mit;
    mainProgram = "merremia-wallpaper";
  };
}
