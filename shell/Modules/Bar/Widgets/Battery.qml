import QtQuick
import Quickshell
import qs.Commons
import qs.Widgets
import qs.Services

NButton {
    id: root

    property real scaling: 1
    property ShellScreen screen

    tooltipText: "" + BatteryService.percentage
    //baseSize: Style.capsuleHeight * scaling
    text: BatteryService.displayString
    textColor: BatteryService.statusColor
}
