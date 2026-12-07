import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../../shell"

Rectangle {
    id: storeWindow
    width: 920
    height: 600
    radius: FlowTheme.windowRadius
    color: FlowTheme.glassSurface
    border.width: 1
    border.color: FlowTheme.glassBorder

    property var catalog: [
        { name: "Visual Studio Code", desc: "Code editor for building and debugging", cmd: "flatpak install -y flathub com.visualstudio.code" },
        { name: "Spotify",            desc: "Music streaming and podcasts",            cmd: "flatpak install -y flathub com.spotify.Client" },
        { name: "GIMP",               desc: "Image manipulation and photo editing",    cmd: "pacman -S --noconfirm gimp" },
        { name: "Discord",            desc: "Voice, video, and community chat",        cmd: "flatpak install -y flathub com.discordapp.Discord" },
        { name: "LibreOffice",        desc: "Documents, spreadsheets, presentations",  cmd: "pacman -S --noconfirm libreoffice-fresh" },
        { name: "Mission Center",     desc: "Windows-style system monitor",            cmd: "pacman -S --noconfirm mission-center" }
    ]

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 20

        RowLayout {
            Layout.fillWidth: true
            Text {
                text: "Flowwos Store"
                font.family: FlowTheme.fontFamily
                font.pixelSize: 22
                font.weight: Font.Medium
                color: FlowTheme.textPrimary
            }
            Item { Layout.fillWidth: true }
            Rectangle {
                width: 240; height: 34; radius: 8
                color: FlowTheme.glassRaised
                border.width: 1; border.color: FlowTheme.glassBorder
                TextField {
                    id: storeSearch
                    anchors.fill: parent
                    placeholderText: "Search apps"
                    color: FlowTheme.textPrimary
                    background: Item {}
                }
            }
        }

        GridLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            columns: 2
            columnSpacing: 16
            rowSpacing: 16

            Repeater {
                model: storeWindow.catalog
                delegate: Rectangle {
                    visible: storeSearch.text.length === 0 ||
                             modelData.name.toLowerCase().indexOf(storeSearch.text.toLowerCase()) !== -1
                    Layout.fillWidth: true
                    height: 112
                    radius: 12
                    color: FlowTheme.glassRaised
                    border.width: 1
                    border.color: FlowTheme.glassBorder

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 16
                        spacing: 16

                        Rectangle {
                            width: 48; height: 48
                            radius: FlowTheme.squircleRadius
                            color: FlowTheme.glassSurface
                            border.width: 1; border.color: FlowTheme.glassBorder
                            Text {
                                anchors.centerIn: parent
                                text: modelData.name.slice(0, 2)
                                font.pixelSize: 15
                                font.weight: Font.Medium
                                color: FlowTheme.textPrimary
                            }
                        }

                        Column {
                            Layout.fillWidth: true
                            spacing: 4
                            Text { text: modelData.name; font.pixelSize: 15; font.weight: Font.Medium; color: FlowTheme.textPrimary }
                            Text { text: modelData.desc; font.pixelSize: 12; color: FlowTheme.textSecondary }
                        }

                        Rectangle {
                            width: 84; height: 32; radius: 8
                            color: FlowTheme.accent
                            Text {
                                anchors.centerIn: parent
                                text: "Install"
                                font.pixelSize: 12
                                font.weight: Font.Medium
                                color: "#07080D"
                            }
                        }
                    }
                }
            }
        }
    }
}
