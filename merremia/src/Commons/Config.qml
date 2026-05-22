pragma Singleton

import Quickshell
import QtQuick
import qs.Commons

Singleton {
    id: root

    property string shellName: "quickBar"

    // --- Persistent Files
    property string cacheDir: Quickshell.env("HOME") + "/.cache" + "/" + shellName + "/"

    // --- System information
    property string template: "{USER}@{HOST}"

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

    // --- Clock Settings
    property string clockFormat: "HH:MM"

    signal settingsLoaded

    Component.onCompleted: {
        Logger.log("Settings", "Settings loaded");
        settingsLoaded();
    }
}
