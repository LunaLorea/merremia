{pkgs, ...}:
pkgs.stdenvNoCC.mkDerivation {
  name = "merremia";
  src = ./src;

  nativeBuildInputs = [
    pkgs.qt6.wrapQtAppsHook
  ];

  buildInputs = [
    pkgs.qt6.qtbase
    pkgs.qt6.qtmultimedia
  ];

  buildPhase = ''
    mkdir $out
    mkdir -p $out/bin/shell
    cp $src/* $out/bin/shell -r
    ln -s ${pkgs.quickshell}/bin/qs $out/bin/merremia-shell
  '';

  preFixup = ''
    qtWrapperArgs+=(
      --set-default QS_CONFIG_PATH "$out/bin/shell"
    )
  '';

  meta = {
    description = "A desktop shell for Wayland built with quickshell";
    homepage = "https://codeberg.org/lunalorea/Merremia";
    license = pkgs.lib.licenses.mit;
    mainProgram = "merremia-shell";
  };
}
