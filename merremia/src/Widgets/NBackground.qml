import QtQuick
import qs.Commons

Rectangle {
    id: root

    radius: parent.radius || 0

    color: Colors.bgSecondary
    opacity: Config.data.bar.style.backgroundOpacity.bar
    clip: true
}
