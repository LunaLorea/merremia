{
  coreutils,
  networkmanager,
}:
''
  pragma Singleton

  import Quickshell

  Singleton {
    id: root

    property string coreutils: "${coreutils}"
    property string networkmanager: "${networkmanager}"
  }
''
