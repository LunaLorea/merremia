pragma Singleton

import Quickshell
import QtQuick

Singleton {
  id: root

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
