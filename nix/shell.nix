{
  alejandra,
  mkShellNoCC,
  quickshell,
  ...
}:
mkShellNoCC {
  packages = [
    alejandra
    quickshell
  ];
}
