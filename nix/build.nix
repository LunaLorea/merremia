{
  runCommandLocal,
  merremia,
  ...
}: let
  qsConfig = ../qsConfig;
  shell = ../shell;
in
  runCommandLocal "merremia-shell" {} ''
    mkdir $out
    mkdir $out/shell
    echo "copy shell.qml"
    cp ${shell}/shell.qml $out/shell
    echo "copy color config"
    mkdir $out/shell/Commons
    cp ${merremia.config.colors.colorQml} $out/shell/Commons/Colors.qml
    echo "copy general config file"
    cp ${merremia.config.configFile} $out/shell/Commons/Config.qml
    echo "linking static shell config"
    cp -as --update=none ${shell}/* $out/shell
    echo "linking generated files"
    cp -as --update=none ${qsConfig}/* $out/shell
  ''
