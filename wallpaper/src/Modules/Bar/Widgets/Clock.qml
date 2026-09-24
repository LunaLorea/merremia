import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import qs.Widgets
import qs.Commons
import qs.Services

Rectangle {
    id: root

    property ShellScreen screen
    readonly property var now: Time.date
    property real scaling: 10
    readonly property var config: Config.data.bar.widgets.clock
    property string tooltipText: format(config.tooltipTemplate)

    implicitWidth: (loader.width + 2 * (Config.data.bar.capsule ? Style.marginM : 0) * scaling)
    implicitHeight: Style.capsuleHeight * scaling

    radius: Style.radiusS * scaling
    color: Config.data.bar.capsule ? Colors.data.bgSecondary : Colors.data.transparent

    function format(template) {
        let result = template.replace(/{([^}]*)}/g, (_, key) => {
            return Qt.formatDateTime(now, key);
        });
        return result;
    }
    Item {
        id: clockContainer
        anchors.centerIn: parent
        anchors.fill: parent

        Loader {
            id: loader

            anchors.centerIn: parent

            sourceComponent: ColumnLayout {
                anchors.centerIn: parent
                spacing: 2

                Repeater {
                    id: repeater
                    model: root.format(root.config.template).split("\\n")
                    NText {
                        visible: text !== ""
                        text: modelData

                        font.pointSize: Style.fontSizeM * root.scaling
                        font.weight: Style.fontWeightBold
                        color: Colors.data.fgSecondary

                        wrapMode: Text.WordWrap
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                    }
                }
            }
        }
    }

    MouseArea {
        enabled: true
        anchors.fill: parent
        cursorShape: root.enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
        hoverEnabled: true
        onEntered: {
            TooltipService.show(root, root.tooltipText, "auto", 1000);
        }
        onExited: {
            TooltipService.hide();
        }
    }
}
