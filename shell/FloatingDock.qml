import QtQuick
import QtQuick.Layouts

Rectangle {
    id: dock
    height: 60
    width: dockRow.implicitWidth + 24
    radius: FlowTheme.pillRadius
    color: FlowTheme.glassSurface
    border.width: 1
    border.color: FlowTheme.glassBorder

    signal openStartMenu()
    signal openLaunchpad()
    signal launchApp(string appId)

    property var pinnedApps: [
        { id: "start",     label: "Start",     running: false },
        { id: "launchpad", label: "Launchpad", running: false },
        { id: "files",     label: "Files",     running: false },
        { id: "terminal",  label: "Terminal",  running: true  },
        { id: "store",     label: "Store",     running: false },
        { id: "settings",  label: "Settings",  running: false }
    ]

    Row {
        id: dockRow
        anchors.centerIn: parent
        spacing: 10

        Repeater {
            model: dock.pinnedApps
            delegate: Item {
                width: 42
                height: 46

                // Uniform squircle icon container
                Rectangle {
                    id: squircle
                    width: 38
                    height: 38
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.top
                    radius: FlowTheme.squircleRadius
                    color: FlowTheme.glassRaised
                    border.width: 1
                    border.color: FlowTheme.glassBorder

                    Text {
                        anchors.centerIn: parent
                        text: modelData.label.slice(0, 2)
                        font.family: FlowTheme.fontFamily
                        font.pixelSize: 12
                        font.weight: Font.Medium
                        color: FlowTheme.textPrimary
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            if (modelData.id === "start") dock.openStartMenu()
                            else if (modelData.id === "launchpad") dock.openLaunchpad()
                            else dock.launchApp(modelData.id)
                        }
                    }
                }

                // Active app indicator dot
                Rectangle {
                    visible: modelData.running
                    width: 6
                    height: 3
                    radius: 2
                    color: FlowTheme.accent
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottom: parent.bottom
                }
            }
        }
    }
}
