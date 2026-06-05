import Quickshell

import QtQuick

import qs.Commons
import qs.Services

import qs.Modules.Bar
import qs.Modules.Bar.Audio
import qs.Modules.Bar.Bluetooth
import qs.Modules.Bar.WiFi
import qs.Modules.ControlCenter

ShellRoot {
    id: shellRoot

    Loader {
        id: bar
        active: Config.isLoaded && Config.data.bar.enable
        source: (Config.isLoaded && ScalingService.isLoaded) ? Qt.resolvedUrl("./Modules/Bar/Bar.qml") : ""
    }

    BluetoothPanel {
        id: bluetoothPanel
        objectName: "bluetoothPanel"
    }

    ControlCenterPanel {
        id: controlCenterPanel
        objectName: "controlCenterPanel"
    }

    AudioPanel {
        id: audiopanel
        objectName: "audioPanel"
    }

    WiFiPanel {
        id: wifipanel
        objectName: "wifiPanel"
    }
}
