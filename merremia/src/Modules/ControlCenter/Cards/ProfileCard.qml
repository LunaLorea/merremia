import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Widgets
import qs.Modules.ControlCenter
import qs.Commons
import qs.Services
import qs.Widgets

RowLayout {
    id: root

    property string uptimeText: "--"
    property real scaling: 1
    property var panel: null

    readonly property var config: Config.data.bar.widgets.controlCenter.widgets.profileCard

    property var templateData: {
        "user": Quickshell.env("USER"),
        "hostname": hostname.text()
    }

    FileView {
        id: hostname
        path: "/etc/hostname"
    }

    function format(template) {
        let data = root.templateData;
        let result = template.replace(/{\s*(\w+?)\s*}/g, (_, key) => {
            if (data[key] != undefined) {
                return data[key];
            }
            return `{{key}}`;
        });
        return result;
    }

    spacing: Style.marginM * scaling

    NText {
        text: root.format(root.config.template)
        font.pointSize: Style.fontSizeL * scaling
        font.weight: Style.fontWeightBold
        color: Colors.data.fgPrimary
        Layout.fillWidth: true
    }

    NIconButton {
        icon: "close"
        tooltipText: "close Panel"
        baseSize: Style.baseWidgetSize * 0.8 * scaling
        onClicked: {
            root.panel.close();
        }
    }
}
