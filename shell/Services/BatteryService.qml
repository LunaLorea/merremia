pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.UPower
import qs.Commons

Singleton {
    id: root

    // Public values
    property UPowerDevice displayDevice: UPower.displayDevice

    property string template: Config.bar.widgets.battery.template
    property string displayString: template.replace("$icon", statusIcon).replace("$percent", percentage)
    property string percentage: batteryPercentage > -1 ? (batteryPercentage) : "?"
    property string statusIcon: Icon.get(getStatusIcon(batteryPercentage))
    property color statusColor: batteryPercentage * 100 <= 20 ? Colors.accOrange : Colors.fgPrimary
    property int sleepDuration: 100

    property bool hasBattery: displayDevice.isLaptopBattery
    property bool charging: (["PendingCharge", "Charging", "Fully Charged"].indexOf(UPowerDeviceState.toString(displayDevice.state)) > -1)
    property real health: displayDevice.healthPercentage
    property real timeToEmpty: displayDevice.timeToEmpty
    property real timeToFull: displayDevice.timeToFull
    property real batteryPercentage: 0.0 + Math.floor(displayDevice.percentage * 100)

    function getStatusIcon(batteryPercentage) {
        if (batteryPercentage < 0) {
            return "battery-error";
        }
        if (charging) {
            return "battery-charging";
        }
        var batteryFloored = Math.floor((batteryPercentage + 5) / 10);
        switch (batteryFloored) {
        case (10):
            return "battery-100";
        case 9:
            return "battery-90";
        case 8:
            return "battery-80";
        case 7:
            return "battery-70";
        case 6:
            return "battery-60";
        case 5:
            return "battery-50";
        case 4:
            return "battery-40";
        case 3:
            return "battery-30";
        case 2:
            return "battery-20";
        case 1:
            return "battery-10";
        case 0:
            return "battery-0";
        default:
            return "battery-error";
        }
    }
}
