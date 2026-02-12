import QtQuick
import qs.Commons

Rectangle {
  id: root
  
  anchors.fill: parent
  radius: parent.radius || 0

  color: Colors.bgSecondary
  opacity: Settings.bar.backgroundOpacity.bar
  clip: true
}
