{
  alejandra,
  mkShellNoCC,
  quickshell,
}:
mkShellNoCC {
  packages = [
    alejandra
    quickshell
  ];

  shellHook = ''
    rm .dev -r
    mkdir .dev
    cp $PWD/shell/shell.qml $PWD/.dev/
    cp -as $PWD/shell/. $PWD/.dev/
    cp -as $PWD/qsConfig/. $PWD/.dev/
    qs -p $PWD/.dev
  '';
}
