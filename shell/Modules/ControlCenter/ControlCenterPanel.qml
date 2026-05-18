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

    function gridElement(columns, rows) {
        let gridWidth = root.implicitWidth;
        let gridHeight = root.implicitHeight;
        let gridColumns = 6;
        let gridRows = 8;

        let cardSpacing = Style.marginL * root.scaling;
        let cellSize = (gridWidth - (cardSpacing * (1 + gridColumns))) / gridColumns;
        let width = cellSize * columns + cardSpacing * (columns - 1);
        let height = cellSize * rows + cardSpacing * (rows - 1);
        Logger.log("gridElement", width, height);
        return {
            width,
            height
        };
    }

    panelContent: Rectangle {
        id: content

        color: Colors.transparent

        anchors.fill: parent
        property real cardSpacing: Style.marginL * root.scaling

        // Layout content
        ColumnLayout {
            anchors.fill: parent
            anchors.margins: content.cardSpacing
            spacing: content.cardSpacing
            property real cellSize: 75 * root.scaling
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: parent.cellSize
                border.width: 0
                color: Colors.transparent
                ProfileCard {}
            }
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: parent.cellSize
                border.width: 0
                color: Colors.transparent
                SystemControll {}
            }
        }
    }
}
