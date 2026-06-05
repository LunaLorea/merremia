import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Widgets
import qs.Modules.ControlCenter
import qs.Commons
import qs.Services
import qs.Widgets

NBox {
    id: root

    property string uptimeText: "--"
    property real scaling: 1

    readonly property var config: Config.data.bar.widgets.controlCenter.widgets.profileCard

    property var templateData: {
        "user": Quickshell.env("USER"),
        "hostname": hostname.text()
    }

    FileView {
        id: hostname
        path: "/etc/hostname"
    }

    function format(template) {
        let data = root.templateData;
        let result = template.replace(/{\s*(\w+?)\s*}/g, (_, key) => {
            if (data[key] != undefined) {
                return data[key];
            }
            return `{{key}}`;
        });
        return result;
    }

    RowLayout {
        id: content
        anchors {
            fill: parent
            margins: Style.marginM * scaling
        }
        spacing: Style.marginS * scaling
        NIconButton {
            id: network

            tooltipText: "shutdown"
            baseSize: Style.capsuleHeight * scaling
            icon: {
                try {
                    if (NetworkService.ethernetConnected) {
                        return "ethernet";
                    }
                    let connected = false;
                    let signalStrength = 0;
                    for (const net in NetworkService.networks) {
                        if (NetworkService.networks[net].connected) {
                            connected = true;
                            signalStrength = NetworkService.networks[net].signal;
                            break;
                        }
                    }
                    return connected ? NetworkService.signalIcon(signalStrength) : "wifi-off";
                } catch (error) {
                    Logger.error("Wi-Fi", "Error getting icon:", error);
                    return "signal_wifi_bad";
                }
            }
            onClicked: PanelService.getPanel("wifiPanel")?.toggle(this)
        }
        NIconButton {
            id: bluetooth

            tooltipText: "reboot"
            baseSize: Style.capsuleHeight * scaling
            icon: BluetoothService.discovering ? "bluetooth-disc" : (BluetoothService.enabled ? "bluetooth-on" : "bluetooth-off")
            onClicked: PanelService.getPanel("bluetoothPanel")?.toggle(this)
        }
        NIconButton {
            id: speaker

            baseSize: Style.capsuleHeight * scaling
            icon: AudioService.muted ? "volume-mute" : "volume-high"

            property int wheelAccumulator: 0
            onWheel: function (delta) {
                wheelAccumulator += delta;
                if (wheelAccumulator >= 120) {
                    wheelAccumulator = 0;
                    AudioService.increaseVolume();
                } else if (wheelAccumulator <= -120) {
                    wheelAccumulator = 0;
                    AudioService.decreaseVolume();
                }
            }
            onClicked: AudioService.setOutputMuted(!AudioService.muted)
        }
        NIconButton {
            id: microphone

            baseSize: Style.capsuleHeight * scaling
            icon: AudioService.inputMuted ? "microphone-mute" : "microphone"

            onWheel: function (delta) {
                wheelAccumulator += delta;
                if (wheelAccumulator >= 120) {
                    wheelAccumulator = 0;
                    AudioService.increaseVolume();
                } else if (wheelAccumulator <= -120) {
                    wheelAccumulator = 0;
                    AudioService.decreaseVolume();
                }
            }
            onClicked: AudioService.setInputMuted(!AudioService.inputMuted)
        }
    }
}
