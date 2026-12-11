import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

PanelWindow {
    id: root

    property bool open: false

    visible: open

    implicitWidth: 620
    implicitHeight: 500

    color: "transparent"

    aboveWindows: true

    WlrLayershell.keyboardFocus: open
        ? WlrKeyboardFocus.OnDemand
        : WlrKeyboardFocus.None

    anchors {
        top: true
        left: true
        right: true
        bottom: true
    }

    margins {
        top: 65
        bottom: 25
        left: 25
        right: 25
    }

    // Dark transparent overlay
    Rectangle {
        anchors.fill: parent

        color: "#000000"
        opacity: root.open ? 0.35 : 0

        Behavior on opacity {
            NumberAnimation {
                duration: 150
            }
        }

        MouseArea {
            anchors.fill: parent

            onClicked: root.close()
        }
    }

    Rectangle {
        id: popup

        width: 600
        height: 450

        anchors.centerIn: parent

        radius: 18

        color: Theme.bgBase

        border.color: Theme.bgBorder
        border.width: 1

        opacity: root.open ? 1 : 0

        scale: root.open ? 1 : 0.94

        Behavior on opacity {
            NumberAnimation {
                duration: 160
            }
        }

        Behavior on scale {
            NumberAnimation {
                duration: 180
                easing.type: Easing.OutCubic
            }
        }

        MouseArea {
            anchors.fill: parent

            // Prevent click-through to the background.
            onClicked: function(mouse) {
                mouse.accepted = true
            }
        }

        ColumnLayout {
            anchors.fill: parent

            anchors.margins: 22

            spacing: 14

            // Header
            RowLayout {
                Layout.fillWidth: true

                Text {
                    text: "Themes"

                    color: Theme.textPrimary

                    font.pixelSize: 22
                    font.bold: true
                }

                Item {
                    Layout.fillWidth: true
                }

                Text {
                    text: `${Theme.themes.length} themes`

                    color: Theme.textMuted

                    font.pixelSize: 11
                }
            }

            Text {
                Layout.fillWidth: true

                text: "Choose a color scheme"

                color: Theme.textSecondary

                font.pixelSize: 12
            }

            // Theme grid
            GridView {
                id: grid

                Layout.fillWidth: true
                Layout.fillHeight: true

                clip: true

                cellWidth: 178
                cellHeight: 96

                model: Theme.themes

                delegate: Item {
                    width: grid.cellWidth
                    height: grid.cellHeight

                    Rectangle {
                        id: card

                        anchors.fill: parent

                        anchors.margins: 5

                        radius: 12

                        color: modelData.bgSurface

                        border.width:
                            index === Theme.currentTheme ? 2 : 1

                        border.color:
                            index === Theme.currentTheme
                            ? modelData.accentPrimary
                            : modelData.bgBorder

                        Behavior on border.color {
                            ColorAnimation {
                                duration: 120
                            }
                        }

                        MouseArea {
                            anchors.fill: parent

                            hoverEnabled: true

                            onClicked: {
                                root.selectTheme(index)
                            }

                            onEntered: {
                                card.color = modelData.bgHover
                            }

                            onExited: {
                                card.color = modelData.bgSurface
                            }
                        }

                        ColumnLayout {
                            anchors.fill: parent

                            anchors.margins: 12

                            spacing: 5

                            RowLayout {
                                Layout.fillWidth: true

                                Rectangle {
                                    Layout.preferredWidth: 32
                                    Layout.preferredHeight: 32

                                    radius: 9

                                    color: modelData.bgBase

                                    border.color:
                                        modelData.accentPrimary

                                    border.width: 2

                                    Rectangle {
                                        width: 9
                                        height: 9

                                        radius: 5

                                        anchors.right: parent.right
                                        anchors.bottom: parent.bottom

                                        anchors.rightMargin: 4
                                        anchors.bottomMargin: 4

                                        color:
                                            modelData.accentPrimary
                                    }
                                }

                                ColumnLayout {
                                    Layout.fillWidth: true

                                    spacing: 1

                                    Text {
                                        Layout.fillWidth: true

                                        text: modelData.name

                                        color: modelData.textPrimary

                                        font.pixelSize: 12
                                        font.bold: true

                                        elide: Text.ElideRight
                                    }

                                    Text {
                                        Layout.fillWidth: true

                                        text: modelData.family

                                        color: modelData.textMuted

                                        font.pixelSize: 9

                                        elide: Text.ElideRight
                                    }
                                }

                                Text {
                                    visible:
                                        index === Theme.currentTheme

                                    text: "✓"

                                    color:
                                        modelData.accentGreen

                                    font.pixelSize: 15
                                }
                            }

                            Item {
                                Layout.fillHeight: true
                            }

                            // Color strip
                            Row {
                                spacing: 4

                                Repeater {
                                    model: [
                                        modelData.accentPrimary,
                                        modelData.accentCyan,
                                        modelData.accentGreen,
                                        modelData.accentOrange,
                                        modelData.accentRed
                                    ]

                                    Rectangle {
                                        width: 22
                                        height: 4

                                        radius: 2

                                        color: modelData
                                    }
                                }
                            }
                        }
                    }
                }

                ScrollBar.vertical: ScrollBar {}
            }

            // Footer
            RowLayout {
                Layout.fillWidth: true

                Text {
                    text: "ESC to close"

                    color: Theme.textMuted

                    font.pixelSize: 10
                }

                Item {
                    Layout.fillWidth: true
                }

                Text {
                    text: "Current: " +
                          Theme.themeFamily +
                          " — " +
                          Theme.themeName

                    color: Theme.textSecondary

                    font.pixelSize: 10
                }
            }
        }
    }

    Keys.onEscapePressed: {
        root.close()
    }

    function openPicker() {
        open = true
    }

    function close() {
        open = false
    }

    function selectTheme(index) {
        if (index < 0 || index >= Theme.themes.length)
            return

        Theme.setTheme(index)

        root.close()

        themeNotification.show(
            Theme.themeName,
            Theme.themeFamily
        )
    }
}