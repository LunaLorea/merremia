import Quickshell
import QtQuick

import qs.Commons
import qs.Modules.Bar.Widgets

Item {
    anchors.fill: parent

    Component.onCompleted: Logger.log("Wallpaper", "loaded")

    Rectangle {
        anchors.fill: parent
        color: Colors.data.bgPrimary
        WiFi {
            scale: 30
            anchors {
                verticalCenter: parent.verticalCenter
                horizontalCenter: parent.horizontalCenter
            }
        }
    }
    Image {
        anchors.fill: parent
        source: Config.data.wallpaper.image
    }
}
