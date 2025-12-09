{
  alejandra,
  mkShellNoCC,
  quickshell,
  lib,
  config,
}:
mkShellNoCC {
  packages = [
    alejandra
    quickshell
  ];

  shellHook = let
    #generatedFiles = {attrset Modules ( Submodules (Submodules) ) --> [{ modulePath= "./Modules/ModuleName/Submodule/SubmoduleName..." Config Path = ... . configFile}]};
    #forAll paths in callRec: "./Modules" + path ;
    #generatedFilesList = [];
    capitalize = string:
      lib.strings.toUpper (lib.strings.substring 0 1 string)
      + lib.strings.substring 1 (lib.stringLength string) string;
    appendSubmodule = name: attrs:
      [
        {
          trgPath = "/Modules/${capitalize name}";
          srcPath = toString attrs.configPath;
        }
      ]
      ++ lib.lists.forEach
      (
        if (lib.hasAttr ["modules"] attrs)
        then lib.lists.flatten (lib.mapAttrsToList appendSubmodule attrs.modules)
        else []
      )
      (
        attrs:
          lib.overrideExisting
          attrs
          {trgPath = "/Modules/${capitalize name}" + attrs.trgPath;}
      );
    generatedFiles = lib.mapAttrsToList appendSubmodule config.merremia.Modules;
  in ''
    rm .dev -r
    mkdir .dev
    echo ${generatedFiles}
    cp $PWD/shell/shell.qml $PWD/.dev/
    cp -as $PWD/shell/. $PWD/.dev/
    cp -as $PWD/qsConfig/. $PWD/.dev/
    qs -p $PWD/.dev
  '';
}
