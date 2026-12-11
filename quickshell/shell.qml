import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Mpris
import Quickshell.Bluetooth
import Quickshell.Networking
import Quickshell.Services.UPower
import Quickshell.Services.Pipewire

import "modules"
import "modules/shapes"
import "themes"

PanelWindow{
    id: bar

    anchors {top: true; left: true; right: true}

    implicitHeight: 40

    color: "transparent"

    ThemeIPC{}

    ThemePicker{
        id: themePicker
    }

    ThemeNotification{
        id: themeNotification
    }

    readonly property var player:  Mpris.players.values.find(p => p.isPlaying) ?? Mpris.players.values[0] ?? null


    RowLayout{
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: 10
        spacing: 8 // I am not an UI guy, but does spacing need UI scaling?
        Pill{ // Music; TODO: find a font that can take more complex UTF-8 characters, such as the ones in EDENA's ꧁M꧂꧁U꧂꧁S꧂꧁I꧂꧁C꧂ (lol even vscode can't render it) 
            readonly property string artistLen: bar.player?.trackArtist || "Unknown Artist"
            readonly property string titleLen: bar.player?.trackTitle || ""
            readonly property string fullLen: `${artistLen} - ${titleLen}`

            readonly property real maxArtistLen: Screen.width(screen, Math.round)

            icon: (player.isPlaying) ? "" : ""
            maxLabelWidth: Screen.width(screen) // Find a way for it to also shorten tracks with multiple artists, to allow the title to be read (e.g Prismatic Flare by phosphorrgirl and Aero-Ji)
            label: bar.player ? `${bar.player.trackArtist || "Unknown Artist"} - ${bar.player.trackTitle || ""}` : "Nothing playing" // should redo this, it often displays "nothing playing" incorrectly
        }
    }


    RowLayout{
        id: centerGroup
        anchors.centerIn: parent
        spacing: 8

        Workspaces{}
    }

    RowLayout{
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        anchors.rightMargin: 10
        spacing: 8

        // Audio Volume
        Pill{
            id: vol
            
            readonly property PwNode sink: Pipewire.defaultAudioSink
            readonly property int value: sink?.audio ? Math.round((sink.audio.volume * 100)) : 0
            readonly property bool ready: Number.isFinite(vol.value)

            PwObjectTracker{
                objects: [vol.sink]
            }
            readonly property var volIcons: ["", "", "", "", ""]
            readonly property var iconIdx: vol.value >= 75 ? 4
                                : vol.value >= 50 ? 3
                                : vol.value >= 25 ? 2
                                : vol.value > 0 ? 1 : 0

            icon: vol.ready ? (vol.sink?.audio?.muted ?? false) ? volIcons[0] : volIcons[iconIdx] : ""
            label: vol.ready ? `${vol.value}%` : ""
        }

        // Battery, if applicable
        Pill{
            readonly property var bat: UPower.devices.values.find(b => b.isLaptopBattery)
            readonly property var i_bat: Math.round((bat?.percentage ?? 0) * 100)
            readonly property bool bat_valid: bat?.percentage !== undefined

            readonly property bool isCharging: bat?.state === UPowerDeviceState.Charging || bat?.state === UPowerDeviceState.FullyCharged

            readonly property var chargingIcons: ["󰢟", "󰢜", "󰂆", "󰂇", "󰂈", "󰢝", "󰂉", "󰢞", "󰂊", "󰂋", "󰂅"] // Nerd fonts don't work in vscode, but it goes from 0% to the Alert one to 10-100%, respectively
            readonly property var dischargingIcons: ["󰂃", "󰁺", "󰁻", "󰁼", "󰁽", "󰁾", "󰁿", "󰂀", "󰂁", "󰂂", "󰁹"]
            readonly property int iconIdx: i_bat === 100 ? 10
                                         : i_bat >= 10 ? Math.min(9, Math.floor(i_bat / 10))
                                         : 0
            
            icon: bat_valid ? (isCharging ? chargingIcons[iconIdx] : dischargingIcons[iconIdx]) : ""
            label: bat_valid ? `${i_bat}%` : ""
        }

        // Bluetooth
        Pill{ // TODO: find someone that can test multiple devices with this, might break or look sore for eyes
            icon: "󰂯"
            label: {
                const device = Bluetooth.devices.values.find(d => d.connected && d.batteryAvailable)
                    if (!Bluetooth.defaultAdapter?.enabled){
                        return "Off"
                    } 
                    if (device) {
                        return `${device.name}: ${Math.round(device.battery * 100)}%`
                    }
                        return "On"
                }
            }

        // Wi-Fi connectivity, !! NetworkManager only, can't test right now since I'm using connman
        Pill{
            property bool isWifi: device?.type === DeviceType.Wifi 
            property bool isWired: device?.type === DeviceType.Wired

            icon: (isWifi) ? "" : ((isWired) ? "" : "󰖪")
            label: (isWifi) ? (Networking.Network.name || "Off") : ((isWired) ? "Wired" : "Off")
        }

        // Time
        SystemClock {
            id: clock
            precision: SystemClock.Minutes
        }
        Pill{
            icon: ""
            label: Qt.formatDateTime(clock.date, "hh:mm")
        }
    }
}