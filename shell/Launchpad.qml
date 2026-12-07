import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: launchpad
    anchors.fill: parent
    color: FlowTheme.glassSurface

    signal closeRequested()
    signal launchApp(string appName)

    property var allApps: [
        { name: "Files",         world: "System"  },
        { name: "Terminal",      world: "Linux"   },
        { name: "App Store",     world: "System"  },
        { name: "Settings",      world: "System"  },
        { name: "Task Manager",  world: "System"  },
        { name: "Notepad++",     world: "Windows" },
        { name: "Photoshop",     world: "Windows" },
        { name: "WhatsApp",      world: "Android" },
        { name: "Play Store",    world: "Android" },
        { name: "Notes",         world: "macOS"   },
        { name: "Driver Manager",world: "System"  },
        { name: "Browser",       world: "Linux"   }
    ]

    MouseArea {
        anchors.fill: parent
        onClicked: launchpad.closeRequested()
    }

    ColumnLayout {
        anchors.centerIn: parent
        width: Math.min(parent.width - 120, 820)
        spacing: 28

        Rectangle {
            Layout.alignment: Qt.AlignHCenter
            width: 320
            height: 40
            radius: 12
            color: FlowTheme.glassRaised
            border.width: 1
            border.color: FlowTheme.glassBorder

            TextField {
                id: queryField
                anchors.fill: parent
                placeholderText: "Search applications"
                color: FlowTheme.textPrimary
                horizontalAlignment: Text.AlignHCenter
                background: Item {}
            }
        }

        GridLayout {
            Layout.fillWidth: true
            columns: 4
            columnSpacing: 24
            rowSpacing: 24

            Repeater {
                model: launchpad.allApps
                delegate: Item {
                    visible: queryField.text.length === 0 ||
                             modelData.name.toLowerCase().indexOf(queryField.text.toLowerCase()) !== -1
                    Layout.fillWidth: true
                    height: 96

                    Column {
                        anchors.centerIn: parent
                        spacing: 8
                        Rectangle {
                            width: 56; height: 56
                            radius: FlowTheme.squircleRadius
                            anchors.horizontalCenter: parent.horizontalCenter
                            color: FlowTheme.glassRaised
                            border.width: 1
                            border.color: FlowTheme.glassBorder
                            Text {
                                anchors.centerIn: parent
                                text: modelData.name.slice(0, 2)
                                font.pixelSize: 16
                                font.weight: Font.Medium
                                color: FlowTheme.textPrimary
                            }
                        }
                        Text {
                            text: modelData.name
                            font.pixelSize: 13
                            color: FlowTheme.textPrimary
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            launchpad.launchApp(modelData.name)
                            launchpad.closeRequested()
                        }
                    }
                }
            }
        }
    }
}
