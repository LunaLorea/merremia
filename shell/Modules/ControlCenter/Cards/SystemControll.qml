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

    readonly property var config: Config.bar.widgets.controlCenter.widgets.profileCard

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
            id: shutdown
            Layout.fillWidth: true
            Layout.fillHeight: true

            tooltipText: "shutdown"
            baseSize: Style.capsuleHeight * scaling
            icon: "shutdown"
            onClicked: Quickshell.execDetached(["shutdown", "-h", "now"])
        }
        NIconButton {
            id: reboot
            Layout.fillWidth: true
            Layout.fillHeight: true

            tooltipText: "reboot"
            baseSize: Style.capsuleHeight * scaling
            icon: "reboot"
            onClicked: Quickshell.execDetached(["reboot"])
        }
        NIconButton {
            id: lock

            Layout.fillWidth: true
            Layout.fillHeight: true

            tooltipText: "lock with swaylock"
            baseSize: Style.capsuleHeight * scaling
            icon: "lock"
            onClicked: function () {
                PanelService.closeAllPanels();
                Quickshell.execDetached(["lock"]);
            }
        }
        NIconButton {
            id: hibernate

            Layout.fillWidth: true
            Layout.fillHeight: true

            tooltipText: "hibernate"
            baseSize: Style.capsuleHeight * scaling
            icon: "hibernate"
            onClicked: function () {
                PanelService.closeAllPanels();
                Quickshell.execDetached(["systemctl", "hybrid-sleep"]);
                Quickshell.execDetached(["lock"]);
            }
        }
    }
}
