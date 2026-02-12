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

  Component.onCompleted: Logger.log(scaling)
  panelKeyboardFocus: true

  panelContent: Rectangle {
    id: content

    anchors.fill: parent
    property real cardSpacing: Style.marginL * scaling

    // Layout content
    ColumnLayout {
      id: layout
      x: content.cardSpacing
      y: content.cardSpacing
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.margins: cardSpacing
      spacing: content.cardSpacing


      ProfileCard {
        scaling: root.scaling
        Layout.fillWidth: true
        Layout.preferredHeight: 64 * scaling
      }

    }
  }
}
