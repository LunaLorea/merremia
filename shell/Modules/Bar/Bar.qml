import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import qs.Commons
import qs.Modules.Bar.Widgets
import qs.Widgets
import qs.Services

Variants {
  model: Quickshell.screens

  delegate: Loader {
    id: root
    required property ShellScreen modelData
    property var config: Config.bar.monitors[modelData.name] || Config.bar.monitors["*"]
    property real scaling: ScalingService.getScreenScale(modelData)
    property string barPosition: config.barPosition
    active: config.showBar


    sourceComponent: PanelWindow {
      screen: modelData || null

      anchors {
        bottom: (barPosition == "bottom")
        top: (barPosition == "top")
        left: true
        right: true
      }


      implicitHeight:  (Style.barHeight + ( Config.bar.floating ? Style.marginXS : 0 )) * scaling
      color: Colors.transparent

      Loader {
        id: barLoader

        anchors.fill: parent

        sourceComponent: Item {
          anchors.fill: parent
          clip: true

          MouseArea {
            anchors.fill: parent
            acceptedButtons: Qt.RightButton
          }

          NBackground {}

          // --- Bar Layout
          Item {

            Rectangle {
              anchors.fill: parent
              color: Colors.bgSecondary
              opacity: Settings.bar.backgroundOpacity.bar
            }

            anchors {
              fill: parent
              leftMargin: Config.bar.floating ? Style.marginS * scaling : 0
              rightMargin: Config.bar.floating ? Style.marginS * scaling : 0
              topMargin: Config.bar.floating && config.barPosition == "top" ? Style.marginS * scaling : 0
              bottomMargin: Config.bar.floating && config.barPosition == "bottom" ? Style.marginS * scaling : 0
            }
            // Sections
            Repeater {
              model: ["left", "middle", "right"]
              delegate: NBarSection {
                position: modelData
                widgets: config.barWidgets[modelData]
                screen: root.modelData
                Component.onCompleted: Logger.log("widgetsBarConfig", config.barWidgets[modelData])
              }
            }
          }
        }
      }
    }
  }
}
