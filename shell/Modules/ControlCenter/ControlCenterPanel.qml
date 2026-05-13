import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import qs.Modules.ControlCenter.Cards
import qs.Commons
import qs.Services
import qs.Widgets

NPanel {
    id: root

    // USE GRIDLAYOUT TO ACCOMPLISH GRID

    Component.onCompleted: Logger.log(scaling)
    panelKeyboardFocus: true

    panelContent: Rectangle {
        id: content

        color: Colors.transparent

        anchors.fill: parent
        property real cardSpacing: Style.marginL * scaling

        // Layout content
        GridLayout {
            id: layout
            x: content.cardSpacing
            y: content.cardSpacing
            anchors.fill: parent
            anchors.margins: cardSpacing
            anchors.horizontalCenter: parent.horizontalCenter
            columnSpacing: content.cardSpacing
            rowSpacing: content.cardSpacing
            columns: 4
            rows: 6

            ProfileCard {
                scaling: root.scaling
                Layout.fillWidth: true
                Layout.preferredHeight: 50
                Layout.columnSpan: 4
            }
            ProfileCard {
                scaling: root.scaling
                Layout.fillWidth: true
                Layout.preferredHeight: 50
                Layout.columnSpan: 4
            }
            ProfileCard {
                scaling: root.scaling
                Layout.fillWidth: true
                Layout.preferredHeight: 50
                Layout.columnSpan: 4
            }
            ProfileCard {
                scaling: root.scaling
                Layout.fillWidth: true
                Layout.preferredHeight: 50
                Layout.columnSpan: 4
            }
            ProfileCard {
                scaling: root.scaling
                Layout.fillWidth: true
                Layout.preferredHeight: 50
                Layout.columnSpan: 4
            }
            ProfileCard {
                scaling: root.scaling
                Layout.fillWidth: true
                Layout.preferredHeight: 50
                Layout.columnSpan: 4
            }
            ProfileCard {
                scaling: root.scaling
                Layout.fillWidth: true
                Layout.preferredHeight: 50
                Layout.columnSpan: 4
            }
        }
    }
}
