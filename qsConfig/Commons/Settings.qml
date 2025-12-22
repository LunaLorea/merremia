pragma Singleton

import Quickshell
import QtQuick
import qs.Commons

Singleton {
  id: root

  property string shellName: "quickBar"

  // --- System information
  property string userName: "luna"
  property string hostName: "desktop"

  // --- bar settings
  property var bar: {
    "backgroundOpacity": {
      "bar": 1.000000,
      "section": 0.000000,
      "widgetSeparator": 0.000000
    },
    "capsule": false,
    "floating": false
  }

  // --- monitors
  property list<var> monitors: [
    {
      "name": "*",
      "scale": 1.000000,
      "showBar": true,
      "barPosition": "top",
      "barWidgets": {
        "left": [
          "systemMonitor",
          "workspaces"
        ],
        "middle": [
          "clock"
        ],
        "right": [
          "pomodoro",
          "wifi",
          "bluetooth",
          "audio",
          "controlCenter"
        ]
      }
    },
    {
      "name": "HDMI-A-1",
      "scale": 1.000000,
      "showBar": true,
      "barPosition": "top",
      "barWidgets": {
        "left": [
          "workspaces"
        ],
        "middle": [
          "clock"
        ],
        "right": [
          "pomodoro",
          "wifi",
          "bluetooth",
          "audio",
          "controlCenter"
        ]
      }
    }
  ]


  // --- Clock Settings
  property string clockFormat: "HH:mm dd/MM/yy"


  signal settingsLoaded

  Component.onCompleted: {
    Logger.log("Settings", "Settings loaded")
    settingsLoaded()
  }
  // --- Persistant Files
  property string cacheDir: Quickshell.env("HOME") + "/.cache" + "/" + shellName + "/"
}
