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
    property string tooltipTemplate: Config.bar.widgets.battery.tooltipTemplate
    property string displayString: format(template)
    property string tooltipString: format(tooltipTemplate)
    property string percentage: batteryPercentage > -1 ? (batteryPercentage) : "?"
    property string statusIcon: Icon.get(getStatusIcon(batteryPercentage))
    property string chargingString: UPowerDeviceState.toString(displayDevice.state)
    property string timeString: secondsToString(charging ? timeToFull : timeToEmpty)
    property string time: (timeString == "00:00") ? null : timeString
    property string timeState: charging ? "full" : "empty"
    property color statusColor: batteryPercentage * 100 <= 20 ? Colors.accOrange : Colors.fgPrimary
    property int sleepDuration: 100
    property var data: {
        "icon": root.statusIcon,
        "time": root.time,
        "timeState": root.timeState,
        "percent": root.percentage,
        "state": root.chargingString,
        "health": root.health
    }

    property bool hasBattery: displayDevice.isLaptopBattery
    property bool charging: (["PendingCharge", "Charging", "Fully Charged"].indexOf(chargingString) > -1)
    property real health: displayDevice.healthPercentage
    property string timeToEmpty: displayDevice.timeToEmpty
    property string timeToFull: displayDevice.timeToFull
    property real batteryPercentage: 0.0 + Math.floor(displayDevice.percentage * 100)

    function replaceTemplateVars(template) {
        return template.replace("$icon", statusIcon).replace("$percent", percentage).replace("$state", chargingString).replace("$health", health).replace("$timeState", timeState).replace("$time", time);
    }
    function format(template) {
        let data = root.data;
        let result = template.replace(/{\s*(\w+?)\s*}/g, (_, key) => {
            if (data[key] != undefined) {
                return data[key];
            }
            return `{${key}}`;
        });
        return result;
    }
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
    function secondsToString(seconds) {
        var numhours = Math.floor(seconds / 3600);
        var numminutes = Math.floor((seconds % 3600) / 60);

        if (numhours <= 0) {
            numhours = "00";
        } else if (numhours < 10) {
            numhours = "0" + numhours;
        }

        if (numminutes <= 0) {
            numminutes = "00";
        } else if (numminutes < 10) {
            numminutes = "0" + numminutes;
        }

        return numhours + ":" + numminutes;
    }
}
