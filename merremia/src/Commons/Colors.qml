pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root
    property string colorPath: Config.configDir + "colors.json"
    property bool defaultIsLoaded: false
    property bool userIsLoaded: false
    property bool isLoaded: false
    FileView {
        id: colorFile
        path: colorPath
        printErrors: false
        watchChanges: true
        blockAllReads: true
        onFileChanged: {
            reload();
            loadColors();
        }
        onLoaded: {
            userIsLoaded = true;
            loadColors();
        }
        adapter: adapter
    }

    FileView {
        id: defaultColors
        path: Qt.resolvedUrl("./defaults/colors.json")
        printErrors: false
        watchChanges: false
        onLoaded: {
            defaultIsLoaded = true;
            loadColors();
        }
    }

    function loadColors() {
        if (isLoaded) {
            return;
        }
        if (userIsLoaded) {
            isLoaded = true;
            defaultColors.adapter = null;
            colorFile.adapter = adapter;
            colorFile.reload();
            var uc = JSON.parse(colorFile.text());
            Object.assign(data, uc);
            return;
        }
        if (defaultIsLoaded && !userIsLoaded) {
            colorFile.adapter = null;
            defaultColors.adapter = adapter;
        }
        Qt.callLater(loadColors);
    }

    JsonAdapter {
        id: adapter
        property string bgPrimary: "#15183b" // base00
        property string bgSecondary: "#000000"  // base01
        property string bgTertiary: "#eff1c2"   // base07
        property string bgSelection: "#21728d"  // base02
        property string bgHighlight: "#ce8e78"  // base03

        property string fgPrimary: "#c0f0da"    // base05
        property string fgSecondary: "#dcb253"  // base04
        property string fgTertiary: "#f6f3bc"   // base06

        property string accOrange: "#bf845f"    // base08
        property string accYellow: "#81992d"    // base09
        property string accGreen: "#a09058"     // base0A
        property string accTurqouise: "#8b9561" // base0B
        property string accAqua: "#958a92"      // base0C
        property string accPurple: "#83919c"    // base0D
        property string accPink: "#c4853d"      // base0E
        property string accLightred: "#7e938a"  // base0F

        property string transparent: "transparent"
    }

    readonly property alias data: adapter

    property color bgPrimary: "#15183b" // base00
    property color bgSecondary: "#014c69"  // base01
    property color bgTertiary: "#eff1c2"   // base07
    property color bgSelection: "#21728d"  // base02
    property color bgHighlight: "#ce8e78"  // base03

    property color fgPrimary: "#c0f0da"    // base05
    property color fgSecondary: "#dcb253"  // base04
    property color fgTertiary: "#f6f3bc"   // base06

    property color accOrange: "#bf845f"    // base08
    property color accYellow: "#81992d"    // base09
    property color accGreen: "#a09058"     // base0A
    property color accTurqouise: "#8b9561" // base0B
    property color accAqua: "#958a92"      // base0C
    property color accPurple: "#83919c"    // base0D
    property color accPink: "#c4853d"      // base0E
    property color accLightred: "#7e938a"  // base0F

    property color transparent: "transparent"
}
