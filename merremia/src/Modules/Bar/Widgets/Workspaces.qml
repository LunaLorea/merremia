import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import qs.Commons
import qs.Services
import qs.Widgets

Item {
    id: root

    property real scaling
    property ShellScreen screen

    property bool isDestroying: false
    property real baseSize: Style.baseWidgetSize

    property ListModel localWorkspaces: ListModel {}

    implicitWidth: childrenRect.width
    implicitHeight: childrenRect.height

    function getFocusedLocalIndex() {
        for (var i = 0; i < localWorkspaces.count; i++) {
            if (localWorkspaces.get(i).isFocused === true)
                return i;
        }
        return -1;
    }

    Component.onCompleted: {
        refreshWorkspaces();
    }

    onScreenChanged: refreshWorkspaces()

    Connections {
        target: CompositorService
        function onWorkspacesChanged() {
            refreshWorkspaces();
        }
    }

    function refreshWorkspaces() {
        localWorkspaces.clear();
        if (screen !== null) {
            for (var i = 0; i < CompositorService.workspaces.count; i++) {
                const ws = CompositorService.workspaces.get(i);
                localWorkspaces.append(ws);
            }
        }
        workspaceRepeater.model = localWorkspaces;
    }

    RowLayout {
        spacing: Style.marginS * scaling

        Repeater {
            id: workspaceRepeater
            model: root.localWorkspaces

            Rectangle {
                property bool isHovered: false
                property color textColor: (model.isFocused || isHovered) ? Colors.data.fgTertiary : Colors.data.fgSecondary

                width: (Config.data.bar.capsule ? (model.isFocused ? 40 : Style.capsuleHeight) : Style.capsuleHeight) * scaling
                height: 25 * scaling
                color: isHovered ? Colors.data.bgHighlight : (model.isFocused ? Colors.data.bgSelection : Colors.data.transparent)
                radius: (Config.data.bar.capsule ? width * 0.5 : Style.radiusXS) * scaling

                Behavior on color {
                    ColorAnimation {
                        duration: Style.animationFast
                        easing.type: Easing.InOutQuad
                    }
                }
                Behavior on width {
                    NumberAnimation {
                        duration: Style.animationNormal
                        easing.type: Easing.OutBack
                    }
                }

                property color text: Colors.data.fgSecondary

                NText {
                    color: parent.textColor
                    anchors {
                        verticalCenter: parent.verticalCenter
                        horizontalCenter: parent.horizontalCenter
                    }
                    Behavior on color {
                        ColorAnimation {
                            duration: Style.animationFast
                            easing.type: Easing.InOutQuad
                        }
                    }

                    text: model.name
                    color: parent.text
                    scaling: scaling
                }

                MouseArea {
                    anchors.fill: parent

                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor

                    onEntered: {
                        parent.isHovered = true;
                    }
                    onExited: {
                        parent.isHovered = false;
                    }

                    onClicked: function (mouse) {
                        if (mouse.button === Qt.LeftButton) {
                            CompositorService.switchToWorkspace(model);
                        }
                    }
                }
            }
        }
    }
}
