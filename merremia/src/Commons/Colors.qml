pragma Singleton

import Quickshell
import QtQuick

Singleton {
  id: root

  property color bgPrimary: "#15183b"    // base00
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

  // --- Key Colors:
  property color mPrimary: "#c7a1d8"
  property color mOnPrimary: "#1a151f"

  property color mSecondary: "#a984c4"
  property color mOnSecondary: "#f3edf7"

  property color mTertiary: "#e0b7c9"
  property color mOnTertiary: "#20161f"


  // --- Utility Colors:
  property color mError: "#e9899d"
  property color mOnError: "#1e1418"

  property color mWarning: "#f6c177"
  property color mOnWarning: "#0e0e43"

  property color mGreen: "#8bd5ca"


  // --- Surface Colors:
  property color mSurface: "#1c1822"
  property color mOnSurface: "#e9e4f0"

  property color mSurfaceVariant: "#262130"
  property color mOnSurfaceVariant: "#a79ab0"

  property color mOutline: "#3f374f"
  property color mShadow: "#120f18"

  property color transparent: "transparent"
}
