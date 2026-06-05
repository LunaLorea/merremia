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
        property var config: Config.data.bar.monitors[modelData.name] || Config.data.bar.monitors["*"]
        property real scaling: ScalingService.getScreenScale(modelData)
        property string barPosition: config.position
        active: config.enable
        Component.onCompleted: Logger.log("Bar", scaling, ScalingService.getScreenScale(modelData))

        sourceComponent: PanelWindow {
            id: bar
            screen: modelData || null

            property bool isHidden: Config.data.bar.autoHide.enable
            property bool windowVisible: !Config.data.bar.autoHide.enable
            visible: !isHidden || windowVisible || !Config.data.bar.autoHide.enable || PanelService.hasOpenedPanel

            WlrLayershell.exclusionMode: (Config.data.bar.autoHide.enable && !Config.data.bar.autoHide.takeupSpace) ? ExclusionMode.Ignore : ExclusionMode.Auto
            anchors {
                bottom: (barPosition == "bottom")
                top: (barPosition == "top")
                left: true
                right: true
            }

            Loader {
                id: trigger
                active: Config.data.bar.autoHide.enable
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
                interval: Config.data.bar.autoHide.timer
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

            implicitHeight: (Style.barHeight + (Config.data.bar.floating ? Style.marginXS : 0)) * scaling
            color: Colors.data.transparent

            Loader {
                id: barLoader

                anchors.fill: parent

                sourceComponent: Item {
                    anchors.fill: parent
                    clip: true

                    opacity: (bar.isHidden && Config.data.bar.autoHide.enable) ? 0 : 1
                    Behavior on opacity {
                        enabled: Config.data.bar.autoHide.enable
                        NumberAnimation {
                            duration: Style.animationFast
                            easing.type: Easing.OutQuad
                        }
                    }

                    Connections {
                        target: PanelService
                        function onWillClose() {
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
                            color: Colors.data.bgSecondary
                            opacity: Config.data.bar.style.backgroundOpacity.bar
                        }

                        anchors {
                            fill: parent
                            leftMargin: Config.data.bar.floating ? Style.marginS * scaling : 0
                            rightMargin: Config.data.bar.floating ? Style.marginS * scaling : 0
                            topMargin: Config.data.bar.floating && config.barPosition == "top" ? Style.marginS * scaling : 0
                            bottomMargin: Config.data.bar.floating && config.barPosition == "bottom" ? Style.marginS * scaling : 0
                        }
                        // Sections
                        Repeater {
                            model: ["left", "middle", "right"]
                            delegate: NBarSection {
                                position: modelData
                                widgets: config.widgets[modelData]
                                screen: root.modelData
                                Component.onCompleted: Logger.log("widgetsBarConfig", config.widgets[modelData])
                            }
                        }
                    }
                }
            }
        }
    }
}
