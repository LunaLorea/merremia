import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import qs.Commons
import qs.Widgets
import qs.Services

Variants {
    model: Quickshell.screens

    delegate: Loader {
        id: root
        required property ShellScreen modelData
        property var config: Config.bar.monitors[modelData.name] || Config.bar.monitors["*"]
        property real scaling: ScalingService.getScreenScale(modelData)
        property string barPosition: config.barPosition
        active: config.showBar

        sourceComponent: PanelWindow {
            id: bar
            screen: modelData || null

            property bool isHidden: Config.bar.autoHide.enable
            property bool windowVisible: !Config.bar.autoHide.enable
            visible: !isHidden || windowVisible || !Config.bar.autoHide.enable || PanelService.hasOpenedPanel

            WlrLayershell.exclusionMode: (Config.bar.autoHide.enable && !Config.bar.autoHide.takeupSpace) ? ExclusionMode.Ignore : ExclusionMode.Auto

            anchors {
                bottom: (barPosition == "bottom")
                top: (barPosition == "top")
                left: true
                right: true
            }

            Loader {
                id: trigger
                active: Config.bar.autoHide.enable
                sourceComponent: BarTriggerZone {
                    screen: bar.screen
                    config: root.config
                    onHovered: {
                        bar.isHidden = false;
                        bar.windowVisible = true;
                    }
                }
            }

            Timer {
                id: autoHideTimer
                interval: Config.bar.autoHide.timer
                repeat: false
                onTriggered: {
                    if (PanelService.hasOpenedPanel) {
                        bar.isHidden = !PanelService.hasOpenedPanel;
                        return;
                    } else {
                        bar.isHidden = true;
                        running = false;
                        windowHideTimer.running = true;
                    }
                }
            }

            Timer {
                id: windowHideTimer
                interval: Style.animationFast
                onTriggered: {
                    if (bar.isHidden)
                        bar.windowVisible = false;
                }
            }

            implicitHeight: (Style.barHeight + (Config.bar.floating ? Style.marginXS : 0)) * scaling
            color: Colors.transparent

            Loader {
                id: barLoader

                anchors.fill: parent

                sourceComponent: Item {
                    anchors.fill: parent
                    clip: true

                    opacity: (bar.isHidden && Config.bar.autoHide.enable) ? 0 : 1
                    Behavior on opacity {
                        enabled: Config.bar.autoHide.enable
                        NumberAnimation {
                            duration: Style.animationFast
                            easing.type: Easing.OutQuad
                        }
                    }

                    Connections {
                        target: PanelService
                        onWillClose: {
                            bar.isHidden = true;
                            windowHideTimer.running = true;
                        }
                    }
                    MouseArea {
                        anchors.fill: parent
                        acceptedButtons: Qt.RightButton
                    }
                    HoverHandler {
                        id: hoverHandler

                        onHoveredChanged: {
                            if (hovered) {
                                autoHideTimer.running = false;
                                bar.isHidden = false;
                                windowHideTimer.running = false;
                            } else {
                                autoHideTimer.running = true;
                            }
                        }
                    }

                    NBackground {}

                    // --- Bar Layout
                    Item {

                        Rectangle {
                            anchors.fill: parent
                            color: Colors.bgSecondary
                            opacity: Settings.bar.backgroundOpacity.bar
                        }

                        anchors {
                            fill: parent
                            leftMargin: Config.bar.floating ? Style.marginS * scaling : 0
                            rightMargin: Config.bar.floating ? Style.marginS * scaling : 0
                            topMargin: Config.bar.floating && config.barPosition == "top" ? Style.marginS * scaling : 0
                            bottomMargin: Config.bar.floating && config.barPosition == "bottom" ? Style.marginS * scaling : 0
                        }
                        // Sections
                        Repeater {
                            model: ["left", "middle", "right"]
                            delegate: NBarSection {
                                position: modelData
                                widgets: config.barWidgets[modelData]
                                screen: root.modelData
                                Component.onCompleted: Logger.log("widgetsBarConfig", config.barWidgets[modelData])
                            }
                        }
                    }
                }
            }
        }
    }
}
