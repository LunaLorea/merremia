import QtQuick
import Quickshell
import qs.Commons
import qs.Widgets
import qs.Services

NIconButton {
  id: root

  property real scaling: 1

  tooltipText: BatteryService.percentage
  baseSize: Style.capsuleHeight * scaling
  icon: BatteryService.statusIcon
}


