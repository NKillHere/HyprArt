import Quickshell
import QtQuick

PanelWindow {
    id: root

    property bool visibleNotification: false
    property string themeName: ""
    property string themeFamily: ""

    visible: visibleNotification

    implicitWidth: 320
    implicitHeight: 82

    anchors {
        top: true
        right: true
    }

    margins {
        top: 54
        right: 18
    }

    color: "transparent"

    // Keep this above normal windows.
    aboveWindows: true

    Rectangle {
        id: card

        anchors.fill: parent

        radius: 14

        color: Theme.bgSurface

        border.color: Theme.bgBorder
        border.width: 1

        opacity: root.visibleNotification ? 1 : 0

        transform: Translate {
            y: root.visibleNotification ? 0 : -12

            Behavior on y {
                NumberAnimation {
                    duration: 180
                    easing.type: Easing.OutCubic
                }
            }
        }

        Behavior on opacity {
            NumberAnimation {
                duration: 160
            }
        }

        Row {
            anchors.fill: parent
            anchors.margins: 14

            spacing: 12

            Rectangle {
                width: 42
                height: 42

                radius: 11

                anchors.verticalCenter: parent.verticalCenter

                color: Theme.bgBase

                border.color: Theme.accentPrimary
                border.width: 2

                Text {
                    anchors.centerIn: parent

                    text: "󰏘"

                    color: Theme.accentPrimary

                    font.pixelSize: 20
                }
            }

            Column {
                anchors.verticalCenter: parent.verticalCenter

                spacing: 3

                Text {
                    text: "Theme Changed"

                    color: Theme.textSecondary

                    font.pixelSize: 11
                    font.bold: true
                }

                Text {
                    text: root.themeName

                    color: Theme.textPrimary

                    font.pixelSize: 15
                    font.bold: true
                }

                Text {
                    text: root.themeFamily

                    color: Theme.textMuted

                    font.pixelSize: 10
                }
            }
        }
    }

    Timer {
        id: hideTimer

        interval: 2200

        onTriggered: {
            root.visibleNotification = false
        }
    }

    function show(name, family) {
        themeName = name
        themeFamily = family

        visibleNotification = true

        hideTimer.restart()
    }
}