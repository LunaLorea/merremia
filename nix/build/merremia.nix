{pkgs, ...}: let
  shell = ../../shell;
in
  pkgs.stdenvNoCC.mkDerivation {
    name = "merremia";
    src = shell;
    buildPhase = ''
      mkdir $out
      mkdir $out/bin
      cp $src/* $out/bin -r
    '';
  }
