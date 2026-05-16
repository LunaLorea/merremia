import QtQuick
import qs.Commons
import qs.Commons
import qs.Services

// Rounded group container using the variant surface color.
// To be used in side panels and settings panes to group fields or buttons.
NBackground {
    id: root
    property bool highlighted: false

    color: highlighted ? Colors.bgHighlight : Colors.bgSecondary
    radius: Style.radiusXS
    border.color: Colors.fgTertiary
    border.width: Math.max(1, Style.borderS * scaling)
    clip: true
}
