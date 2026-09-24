import Quickshell

import QtQuick

import qs.Commons
import qs.Services
import qs.Modules.Bar.Widgets

ShellRoot {
    id: shellRoot

    Connections {
        target: Config
        function onConfigLoaded() {
            shellRoot.tryLoad();
        }
    }
    Connections {
        target: ScalingService
        function onScalingServiceLoaded() {
            shellRoot.tryLoad();
        }
    }

    function tryLoad() {
        if (Config.isLoaded && ScalingService.isLoaded) {
            wallpaperLoader.sourceComponent = wallpaperComp;
            Logger.log("test", "test");
        }
    }

    PanelWindow {
        id: wallpaper
        anchors {
            bottom: true
            top: true
            left: true
            right: true
        }

        aboveWindows: false
        exclusionMode: ExclusionMode.Ignore
        Loader {
            id: wallpaperLoader
            anchors.fill: parent
        }
    }
    Component {
        id: wallpaperComp
        Wallpaper {}
    }
}
