pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.UPower
import qs.Commons

Singleton {
  id: root

  // Public values
  property string percentage: "?"
  property string statusIcon: ""
  property int sleepDuration: Config.bar.widgets.battery.sleepDuration || 60

  property UPowerDevice displayDevice: UPower.displayDevice

  property bool hasBattery: displayDevice.isLaptopBattery
  property bool charging: (["PendingCharge", "Charging"].indexOf(UPowerDeviceState.toString(displayDevice.state)) > -1)
  property real health: displayDevice.healthPercentage
  property real timeToEmpty: displayDevice.timeToEmpty
  property real timeToFull: displayDevice.timeToFull
  property real batteryPercentage: displayDevice.percentage


  Timer {
    id: updateTimer
    interval: root.sleepduration
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: {
      Logger.log("BatteryService", charging, health, timeToEmpty, timeToFull, batteryPercentage)
      root.statusIcon = getStatusIcon()
    }
  }

  function getStatusIcon() {
    if ( root.batteryPercentage == -1 ) {
      return "battery-error"
    }
    if ( root.charging ) {
      return "battery-charging"
    }
    var batteryFloored = Math.floor((root.batteryPercentage + 5) / 10)
    switch (batteryFloored) {
      case 10:
        return "battery-100"
      case 9: 
        return "battery-90"
      case 8: 
        return "battery-90"
      case 7: 
        return "battery-90"
      case 6: 
        return "battery-90"
      case 5: 
        return "battery-90"
      case 4: 
        return "battery-90"
      case 3: 
        return "battery-90"
      case 2: 
        return "battery-90"
      case 1: 
        return "battery-90"
      case 0: 
        return "battery-90"
      default: 
        return "battery-error"
    }
  }
}
