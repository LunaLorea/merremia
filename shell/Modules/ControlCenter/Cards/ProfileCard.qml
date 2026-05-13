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

    function format(template) {
        let result = template.replace(/{\s*(\w+?)\s*}/g, (_, key) => {
            let str = Quickshell.env(key);
            if (str != "" && str != "null") {
                return str;
            }
            return `{{key}}`;
        });
        return result;
    }

    RowLayout {
        id: content
        anchors {
            left: parent.left
            right: parent.right
            top: parent.top
            bottom: parent.bottom
            margins: Style.marginM * scaling
        }
        spacing: Style.marginS * scaling

        NText {
            text: root.format(Config.template)
            Layout.fillWidth: true
        }

        NIconButton {
            id: shutdown

            property real scaling: 1.0

            tooltipText: "shutdown"
            baseSize: Style.capsuleHeight * scaling
            icon: "shutdown"
            onClicked: Quickshell.execDetached(["shutdown", "-h", "now"])
        }
        NIconButton {
            id: reboot

            property real scaling: 1.0

            tooltipText: "reboot"
            baseSize: Style.capsuleHeight * scaling
            icon: "reboot"
            onClicked: Quickshell.execDetached(["reboot"])
        }
        NIconButton {
            id: lock

            property real scaling: 1.0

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

            property real scaling: 1.0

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
