import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root

    implicitWidth: 220
    implicitHeight: 34

    Rectangle {
        anchors.fill: parent

        radius: 9

        color: Theme.bgSurface
        border.color: Theme.bgBorder
        border.width: 1

        RowLayout {
            anchors.fill: parent
            anchors.margins: 3

            spacing: 2

            ToolButton {
                Layout.preferredWidth: 30
                Layout.fillHeight: true

                text: "‹"

                background: Rectangle {
                    radius: 6

                    color: parent.hovered
                           ? Theme.bgHover
                           : "transparent"
                }

                contentItem: Text {
                    text: parent.text

                    color: Theme.textPrimary
                    font.pixelSize: 20

                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }

                onClicked: Theme.previousTheme()
            }

            ComboBox {
                id: selector

                Layout.fillWidth: true
                Layout.fillHeight: true

                model: Theme.themes

                currentIndex: Theme.currentTheme

                textRole: "name"

                onActivated: function(index) {
                    Theme.setTheme(index)
                }

                Connections {
                    target: Theme

                    function onCurrentThemeChanged() {
                        selector.currentIndex = Theme.currentTheme
                    }
                }

                background: Rectangle {
                    color: "transparent"
                }

                contentItem: RowLayout {
                    spacing: 7

                    Rectangle {
                        Layout.preferredWidth: 10
                        Layout.preferredHeight: 10

                        radius: 5

                        color: Theme.accentPrimary
                    }

                    ColumnLayout {
                        Layout.fillWidth: true

                        spacing: 0

                        Text {
                            text: Theme.themeName

                            color: Theme.textPrimary

                            font.pixelSize: 11
                            font.bold: true

                            elide: Text.ElideRight
                        }

                        Text {
                            text: Theme.themeFamily

                            color: Theme.textMuted

                            font.pixelSize: 9

                            elide: Text.ElideRight
                        }
                    }

                    Text {
                        text: "⌄"

                        color: Theme.textSecondary
                        font.pixelSize: 13
                    }
                }

                delegate: ItemDelegate {
                    width: selector.width
                    height: 42

                    background: Rectangle {
                        radius: 6

                        color: index === Theme.currentTheme
                               ? Theme.bgSelected
                               : hovered
                                 ? Theme.bgHover
                                 : Theme.bgSurface
                    }

                    contentItem: RowLayout {
                        anchors.fill: parent

                        anchors.leftMargin: 8
                        anchors.rightMargin: 8

                        spacing: 8

                        Rectangle {
                            Layout.preferredWidth: 24
                            Layout.preferredHeight: 24

                            radius: 5

                            color: modelData.bgBase

                            border.color: modelData.accentPrimary
                            border.width: 2
                        }

                        ColumnLayout {
                            Layout.fillWidth: true

                            spacing: 0

                            Text {
                                text: modelData.name

                                color: Theme.textPrimary

                                font.pixelSize: 11
                                font.bold: true
                            }

                            Text {
                                text: modelData.family

                                color: Theme.textMuted

                                font.pixelSize: 9
                            }
                        }

                        Text {
                            visible: index === Theme.currentTheme

                            text: "✓"

                            color: Theme.accentGreen
                            font.pixelSize: 14
                        }
                    }
                }
            }

            ToolButton {
                Layout.preferredWidth: 30
                Layout.fillHeight: true

                text: "›"

                background: Rectangle {
                    radius: 6

                    color: parent.hovered
                           ? Theme.bgHover
                           : "transparent"
                }

                contentItem: Text {
                    text: parent.text

                    color: Theme.textPrimary
                    font.pixelSize: 20

                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }

                onClicked: Theme.nextTheme()
            }
        }
    }
}