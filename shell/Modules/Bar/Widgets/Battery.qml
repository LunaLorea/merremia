import QtQuick
import QtQuick.Effects
import Quickshell
import qs.Commons
import qs.Widgets
import qs.Services

NButton {
    id: root

    property real scaling: 1
    property ShellScreen screen
    property string powerController: "auto-cpufreq-gtk"

    tooltipText: "" + BatteryService.percentage
    //baseSize: Style.capsuleHeight * scaling
    text: BatteryService.displayString
    textColor: BatteryService.statusColor

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        onClicked: {
            Quickshell.execDetached([powerController]);
            Logger.log("BatteryWidget", "start ", powerController);
        }
        acceptedButtons: Qt.LeftButton
        cursorShape: Qt.PointingHandCursor
    }
}
