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
  name = "merremia";
  src = ./src;
  nativeBuildInputs = [
    qt6.wrapQtAppsHook
  ];

  buildInputs = [
    qt6.qtbase
    qt6.qtmultimedia
    coreutils
    networkmanager
    upower
  ];

  buildPhase =
    let
      binaries = writeTextFile {
        name = "config.json";
        text = (import ./binaries.nix { inherit coreutils networkmanager; });
      };
    in
    ''
      mkdir -p $out/share/merremia/Commons $out/bin
      cp ${binaries} $out/share/merremia/Commons/Binaries.qml 
      cp $src/* $out/share/merremia -ur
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
