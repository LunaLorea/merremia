import Quickshell
import Quickshell.Wayland
import QtQuick

import qs.Commons
import qs.Services

PanelWindow {
    id: root

    // Need to be set when called
    required property ShellScreen screen
    required property var config

    property int triggerSize: 1

    signal hovered

    color: Colors.transparent
    focusable: false

    WlrLayershell.namespace: "merremia-bar-trigger-" + (screen?.name || "unknown")
    WlrLayershell.layer: WlrLayer.Top
    WlrLayershell.exclusionMode: ExclusionMode.Ignore

    anchors {
        bottom: (config.barPosition == "bottom")
        top: (barPosition == "top")
        left: true
        right: true
    }

    implicitWidth: 0
    implicitHeight: 1

    MouseArea {
        id: triggerArea

        anchors.fill: parent
        hoverEnabled: true

        // Default MouseArea only accepts left; right/middle would fall through to Qt Quick's
        // Wayland context-menu delivery, which can SIGSEGV in contextMenuTargets/mapToScene.
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton

        onPressed: function (mouse) {
            if (mouse.button === Qt.RightButton || mouse.button === Qt.MiddleButton)
                mouse.accepted = true;
        }

        onClicked: function (mouse) {
            if (mouse.button === Qt.RightButton || mouse.button === Qt.MiddleButton)
                mouse.accepted = true;
        }

        onEntered: {
            root.hovered();
        }
    }
}
