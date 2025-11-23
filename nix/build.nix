{runCommandLocal, ...}: let
  qsConfig = ../qsConfig;
  shell = ../shell;
in
  runCommandLocal "merremia-shell" {} ''
    mkdir $out
    mkdir $out/shell
    echo "copy shell.qml"
    cp ${shell}/shell.qml $out/shell
    echo "linking static shell config"
    cp -as --update=none ${shell}/* $out/shell
    echo "linking generated files"
    cp -as --update=none ${qsConfig}/* $out/shell
  ''
