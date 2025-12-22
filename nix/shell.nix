{
  alejandra,
  mkShellNoCC,
  quickshell,
  merremia,
  ...
}:
mkShellNoCC {
  packages = [
    alejandra
    quickshell
  ];

  imports = [../configuration/colors.nix];

  shellHook = ''
    rm .dev -r
    mkdir .dev
    cp $PWD/shell/shell.qml $PWD/.dev/
    cp -as $PWD/shell/. $PWD/.dev/
    cp -as $PWD/qsConfig/. $PWD/.dev/
    echo ${merremia.config.colors.primary}
    qs -p $PWD/.dev

  '';
}
