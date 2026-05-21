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

        property real cardSpacing: Style.marginL * root.scaling

        ColumnLayout {
            anchors {
                top: parent.top
                left: parent.left
                right: parent.right
            }
            anchors.margins: content.cardSpacing
            spacing: Style.marginM * scaling
            property real cellSize: (Style.capsuleHeight + 2 * Style.marginM) * root.scaling
            implicitHeight: childrenRect.height

            ProfileCard {
                Layout.fillWidth: true
                panel: root
            }
            NDivider {
                Layout.fillWidth: true
            }

            RowLayout {
                id: rowLayout
                Layout.fillWidth: true
                Layout.preferredHeight: parent.cellSize
                Shortcuts {
                    scaling: root.scaling
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                }
                SystemControll {
                    scaling: root.scaling
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                }
            }
        }
    }
}
