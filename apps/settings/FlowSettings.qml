import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../../shell"

Rectangle {
    id: settingsWindow
    width: 860
    height: 560
    radius: FlowTheme.windowRadius
    color: FlowTheme.glassSurface
    border.width: 1
    border.color: FlowTheme.glassBorder

    property int currentTab: 0
    property var categories: ["System", "Network", "Personalization", "Accounts", "Updates"]

    RowLayout {
        anchors.fill: parent
        spacing: 0

        // Plain-English Sidebar
        Rectangle {
            Layout.preferredWidth: 220
            Layout.fillHeight: true
            color: FlowTheme.glassRaised
            border.width: 1
            border.color: FlowTheme.glassBorder

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 16
                spacing: 6

                Text {
                    text: "Settings"
                    font.pixelSize: 18
                    font.weight: Font.Medium
                    color: FlowTheme.textPrimary
                    Layout.bottomMargin: 12
                }

                Repeater {
                    model: settingsWindow.categories
                    delegate: Rectangle {
                        Layout.fillWidth: true
                        height: 36
                        radius: 8
                        color: settingsWindow.currentTab === index ? FlowTheme.accent : "transparent"
                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.left: parent.left
                            anchors.leftMargin: 12
                            text: modelData
                            font.pixelSize: 13
                            color: settingsWindow.currentTab === index ? "#07080D" : FlowTheme.textPrimary
                        }
                        MouseArea { anchors.fill: parent; onClicked: settingsWindow.currentTab = index }
                    }
                }

                Item { Layout.fillHeight: true }
            }
        }

        // Content Area
        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.margins: 24
            spacing: 16

            Text {
                text: settingsWindow.categories[settingsWindow.currentTab]
                font.pixelSize: 22
                font.weight: Font.Medium
                color: FlowTheme.textPrimary
            }

            Rectangle {
                Layout.fillWidth: true
                height: 64
                radius: 12
                color: FlowTheme.glassRaised
                border.width: 1; border.color: FlowTheme.glassBorder

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 16
                    Text { text: "Appearance mode"; font.pixelSize: 14; color: FlowTheme.textPrimary }
                    Item { Layout.fillWidth: true }
                    Rectangle {
                        width: 96; height: 32; radius: 8
                        color: FlowTheme.accent
                        Text {
                            anchors.centerIn: parent
                            text: FlowTheme.darkMode ? "Dark Mode" : "Light Mode"
                            font.pixelSize: 12
                            color: "#07080D"
                        }
                        MouseArea { anchors.fill: parent; onClicked: FlowTheme.darkMode = !FlowTheme.darkMode }
                    }
                }
            }

            Item { Layout.fillHeight: true }
        }
    }
}
