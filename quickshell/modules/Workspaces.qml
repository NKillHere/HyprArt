import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import "../themes"


Rectangle {
    implicitWidth: row.implicitWidth + 22
    implicitHeight: 33
    radius: height / 2
    color: Theme.bgSurface

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: 8

        Repeater {
            model: Hyprland.workspaces

            Rectangle {
                implicitWidth: modelData.active ? 11 : 6
                implicitHeight: implicitWidth
                radius: height / 2
                color: modelData.active ? "transparent" : Theme.textPrimary
                border.width: modelData.active ? 2 : 0
                border.color: Theme.accentPrimary

                Behavior on implicitWidth {
                    NumberAnimation {
                        duration: 150
                        easing.type: Easing.OutCubic
                    }
                }
            }
        }
    }
}