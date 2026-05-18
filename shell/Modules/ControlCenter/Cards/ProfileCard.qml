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

NBox {
    id: root

    property string uptimeText: "--"
    property real scaling: 1

    readonly property var config: Config.bar.widgets.controlCenter.widgets.profileCard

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

    RowLayout {
        id: content
        anchors {
            fill: parent
            leftMargin: Style.marginM * scaling
        }
        spacing: Style.marginS * scaling

        NText {
            text: root.format(root.config.template)
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignVCenter
        }
    }
}
