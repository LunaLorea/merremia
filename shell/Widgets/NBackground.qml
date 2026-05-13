import QtQuick
import qs.Commons

Rectangle {
    id: root

    anchors.fill: parent
    radius: parent.radius || 0

    color: Colors.bgSecondary
    opacity: Config.bar.backgroundOpacity.bar
    clip: true
}
