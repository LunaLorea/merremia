{
  stdenvNoCC,
  lib,
  qt6,
  quickshell,
}:
stdenvNoCC.mkDerivation {
  name = "merremia";
  src = ./src;
  nativeBuildInputs = [
    qt6.wrapQtAppsHook
  ];

  buildInputs = [
    qt6.qtbase
    qt6.qtmultimedia
  ];

  buildPhase = ''
    mkdir -p $out/share/merremia $out/bin
    cp $src/* $out/share/merremia -r
    ln -s ${quickshell}/bin/qs $out/bin/merremia
  '';

  preFixup = ''
    qtWrapperArgs+=(
      --set-default QS_CONFIG_PATH "$out/share/merremia"
    )
  '';

  meta = {
    description = "A desktop shell for Wayland built with quickshell";
    homepage = "https://codeberg.org/lunalorea/Merremia";
    license = lib.licenses.mit;
    mainProgram = "merremia";
  };
}
