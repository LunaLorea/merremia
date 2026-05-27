pragma Singleton

import Quickshell
import QtQuick
import qs.Commons

Singleton {
    id: root

    property string shellName: "merremia"

    // --- Persistent Files
    readonly property string configDir: ensureTrailingSlash(Quickshell.env("MERREMIA_CONFIG_DIR") || (Quickshell.env("XDG_CONFIG_HOME") || Quickshell.env("HOME") + "/.config") + "/" + shellName + "/")
    readonly property string cacheDir: ensureTrailingSlash(Quickshell.env("MERREMIA_CACHE_DIR") || (Quickshell.env("XDG_CACHE_HOME") || Quickshell.env("HOME") + "/.cache") + "/" + shellName + "/")

    // --- bar settings
    property var bar: {
        "enable": true,
        "backgroundOpacity": {
            "bar": 1.000000,
            "section": 0.000000,
            "widgetSeparator": 0.0
        },
        "capsule": false,
        "floating": false,
        "autoHide": {
            "enable": false,
            "timer": 200.000000,
            "takeupSpace": false
        },
        "monitors": {
            "*": {
                "showBar": true,
                "barPosition": "top",
                "barWidgets": {
                    "left": ["systemMonitor", "workspaces"],
                    "middle": ["clock"],
                    "right": ["pomodoro", "battery", "wifi", "bluetooth", "audio", "controlCenter"]
                }
            },
            "HDMI-A-1": {
                "showBar": true,
                "barPosition": "top",
                "barWidgets": {
                    "left": ["workspaces"],
                    "middle": ["clock"],
                    "right": ["pomodoro", "battery", "wifi", "bluetooth", "audio", "controlCenter"]
                }
            }
        },
        "widgets": {
            "battery": {
                template: "{icon} {percent}%",
                tooltipTemplate: "Charge: {percent}%
{state}
Time to {timeState}: {time}"
            },
            "controlCenter": {
                "widgets": {
                    "profileCard": {
                        template: "{user}@{hostname}"
                    }
                }
            },
            "clock": {
                template: "{hh:mm}",
                tooltipTemplate: "Today is {dddd, dd.MM.yy}"
            }
        }
    }

    // --- monitors
    property list<var> monitors: [
        {
            "name": "*",
            "scale": 1.000000
        },
        {
            "name": "DP-1",
            "scale": 1.000000
        }
    ]

    signal settingsLoaded

    // --- Helper Functions
    function ensureTrailingSlash(path) {
        return path.endsWith("/") ? path : path + "/";
    }

    Component.onCompleted: {
        Logger.log("Settings", "Settings loaded");
        settingsLoaded();
    }
}
