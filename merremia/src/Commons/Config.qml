pragma Singleton

import Quickshell
import QtQuick
import qs.Commons
import Quickshell.Io

Singleton {
    id: root

    property bool isLoaded: false
    property bool defaultConfigLoaded: false
    property bool reloadConfig: false
    property bool directoriesCreated: false

    property string shellName: "merremia"

    signal configLoaded

    // --- Persistent Files
    readonly property string configDir: ensureTrailingSlash(Quickshell.env("MERREMIA_CONFIG_DIR") || (Quickshell.env("XDG_CONFIG_HOME") || Quickshell.env("HOME") + "/.config") + "/" + shellName + "/")
    readonly property string cacheDir: ensureTrailingSlash(Quickshell.env("MERREMIA_CACHE_DIR") || (Quickshell.env("XDG_CACHE_HOME") || Quickshell.env("HOME") + "/.cache") + "/" + shellName + "/")

    readonly property string configFile: Quickshell.env("MERREMIA_CONFIG_FILE") || `${configDir}config.json`

    Component.onCompleted: {
        // ensure settings dir exists
        Quickshell.execDetached(["mkdir", "-p", configDir]);
        Quickshell.execDetached(["mkdir", "-p", cacheDir]);
        directoriesCreated = true;
        Logger.log("Config", "Config directory:", configDir);
        Logger.log("Config", "Cache directory:", cacheDir);
    }

    Timer {
        id: externalReloadTimer
        running: false
        interval: 200
        onTriggered: {
            if (configFileView.path !== undefined) {
                Logger.log("Config", "Reloading Config after external change was detected.");
                reloadConfig = true;
                configFileView.reload();
                loadConfig();
            }
        }
    }

    function scheduleExternalReload() {
        if (!directoriesCreated || configFileView.path === undefined) {
            return;
        }
        externalReloadTimer.restart();
    }

    FileView {
        id: defaultConfig
        path: Qt.resolvedUrl("./defaults/config.json")
        watchChanges: true
        blockAllReads: true
        onLoaded: {
            if (path !== undefined) {
                var rawJSON = null;
                try {
                    rawJSON = JSON.parse(configFileView.text());
                } catch (e) {
                    Logger.warn("Config", "Parsing of external Config failed.", e);
                    return;
                }
                root.data = rawJSON;
                Logger.log("Config", "default config loaded.");
                defaultConfigLoaded = true;
            }
        }
    }

    function loadConfig() {
        Logger.log("Config", "load Config.");
        if (!defaultConfigLoaded) {
            Qt.callLater(loadConfig);
            return;
        }
        if (configFileView.path !== undefined) {
            configFileView.reload();
            var rawJSON = null;
            try {
                rawJSON = JSON.parse(configFileView.text());
            } catch (e) {
                Logger.warn("Config", "Parsing of external Config failed.", e);
                return;
            }
            root.data = Object.assign(root.data, rawJSON);
            if (!isLoaded) {
                Logger.log("Config", "Config loaded");
                isLoaded = true;
            } else {
                Logger.log("Config", "Reloaded external config");
            }
            configLoaded();
        }
    }

    FileView {
        id: configFileView
        path: root.directoriesCreated ? root.configFile : undefined
        printErrors: false
        watchChanges: true
        blockAllReads: true
        onFileChanged: scheduleExternalReload()
        onPathChanged: loadConfig()
    }

    property var data: null

    // --- Helper Functions
    function ensureTrailingSlash(path) {
        return path.endsWith("/") ? path : path + "/";
    }
}
