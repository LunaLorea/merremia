import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import qs.Commons
import qs.Services

import qs.Modules.Bar.Widgets
import qs.Modules.Bar

Item {
    id: root

    property string position: "middle"
    property var widgets
    property ShellScreen screen
    property real scaling: ScalingService.getScreenScale(screen)
    Component.onCompleted: Logger.log("widget", widgets)

    Rectangle {
        anchors.fill: parent
        opacity: Config.data.bar.style.backgroundOpacity.section
        color: (widgets.width > 0) ? Colors.data.bgSecondary : Colors.data.transparent
        radius: Config.data.bar.style.floating ? Style.radiusXXS : 0
    }

    implicitWidth: widgets.width + (Style.marginM * 2 * scaling)
    implicitHeight: Style.barHeight * scaling

    anchors {
        left: (position == "left") ? parent.left : undefined
        right: (position == "right") ? parent.right : undefined
        horizontalCenter: (position == "middle") ? parent.horizontalCenter : undefined
    }

    // Widgets
    RowLayout {
        id: widgets
        //spacing: Style.marginS * scaling

        anchors {
            centerIn: parent
        }

        Repeater {

            // Loading Widgets from Config
            model: root.widgets

            delegate: RowLayout {
                spacing: Style.marginS * scaling
                Rectangle {
                    visible: (model.index > 0) && (Config.data.bar.style.backgroundOpacity.widgetSeparator > 0)
                    width: 2
                    height: Style.capsuleHeight * scaling
                    color: Colors.data.fgSecondary
                    opacity: 1 // Config.data.bar.style.backgroundOpacity.widgetSeparator
                }
                BarWidgetLoader {
                    widgetId: (modelData !== undefined ? modelData : "")
                    widgetProps: {
                        "screen": root.screen || null,
                        "scaling": root.scaling
                    }
                    Layout.alignment: Qt.AlignHCenter
                }
            }
        }
    }
}
