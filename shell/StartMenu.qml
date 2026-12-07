import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: startMenu
    width: 460
    height: 480
    radius: FlowTheme.windowRadius
    color: FlowTheme.glassSurface
    border.width: 1
    border.color: FlowTheme.glassBorder

    signal launchApp(string appId)

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 16

        // Top Search Bar
        Rectangle {
            Layout.fillWidth: true
            height: 36
            radius: 10
            color: FlowTheme.glassRaised
            border.width: 1
            border.color: FlowTheme.glassBorder

            TextField {
                id: searchBox
                anchors.fill: parent
                placeholderText: "Search apps and files"
                color: FlowTheme.textPrimary
                background: Item {}
            }
        }

        Text {
            text: "Pinned apps"
            font.pixelSize: 13
            font.weight: Font.Medium
            color: FlowTheme.textSecondary
        }

        // Pinned Apps Grid
        GridLayout {
            Layout.fillWidth: true
            columns: 4
            columnSpacing: 12
            rowSpacing: 12

            Repeater {
                model: ["Files", "Terminal", "Store", "Settings", "Task Manager", "Browser", "Notes", "Drivers"]
                delegate: Rectangle {
                    Layout.fillWidth: true
                    height: 76
                    radius: FlowTheme.squircleRadius
                    color: FlowTheme.glassRaised
                    border.width: 1
                    border.color: FlowTheme.glassBorder

                    Column {
                        anchors.centerIn: parent
                        spacing: 6
                        Rectangle {
                            width: 32; height: 32; radius: 8
                            anchors.horizontalCenter: parent.horizontalCenter
                            color: FlowTheme.accent
                            opacity: 0.2
                        }
                        Text {
                            text: modelData
                            font.pixelSize: 12
                            color: FlowTheme.textPrimary
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: startMenu.launchApp(modelData)
                    }
                }
            }
        }

        Text {
            text: "Recent files"
            font.pixelSize: 13
            font.weight: Font.Medium
            color: FlowTheme.textSecondary
        }

        Column {
            Layout.fillWidth: true
            spacing: 6
            Repeater {
                model: ["Documents/Roadmap.pdf", "Downloads/installer.exe", "Pictures/wallpaper.png"]
                delegate: Rectangle {
                    width: parent.width
                    height: 32
                    radius: 8
                    color: FlowTheme.glassRaised
                    border.width: 1
                    border.color: FlowTheme.glassBorder
                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: 12
                        text: modelData
                        font.pixelSize: 12
                        color: FlowTheme.textPrimary
                    }
                }
            }
        }
    }
}
