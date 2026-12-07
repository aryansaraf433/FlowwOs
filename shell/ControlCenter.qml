import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: controlCenter
    width: 320
    height: 360
    radius: FlowTheme.pillRadius
    color: FlowTheme.glassSurface
    border.width: 1
    border.color: FlowTheme.glassBorder

    property bool wifiEnabled: true
    property bool btEnabled: true
    property int activeWorkspace: 1
    signal switchWorkspace(int ws)

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        // Toggle Pills: Network, Bluetooth, Dark/Light Mode
        GridLayout {
            Layout.fillWidth: true
            columns: 3
            columnSpacing: 8

            Rectangle {
                Layout.fillWidth: true
                height: 56
                radius: 14
                color: controlCenter.wifiEnabled ? FlowTheme.accent : FlowTheme.glassRaised
                border.width: 1
                border.color: FlowTheme.glassBorder
                Text {
                    anchors.centerIn: parent
                    text: "Wi-Fi"
                    font.pixelSize: 12
                    font.weight: Font.Medium
                    color: controlCenter.wifiEnabled ? "#07080D" : FlowTheme.textPrimary
                }
                MouseArea { anchors.fill: parent; onClicked: controlCenter.wifiEnabled = !controlCenter.wifiEnabled }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 56
                radius: 14
                color: controlCenter.btEnabled ? FlowTheme.accent : FlowTheme.glassRaised
                border.width: 1
                border.color: FlowTheme.glassBorder
                Text {
                    anchors.centerIn: parent
                    text: "Bluetooth"
                    font.pixelSize: 12
                    font.weight: Font.Medium
                    color: controlCenter.btEnabled ? "#07080D" : FlowTheme.textPrimary
                }
                MouseArea { anchors.fill: parent; onClicked: controlCenter.btEnabled = !controlCenter.btEnabled }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 56
                radius: 14
                color: FlowTheme.glassRaised
                border.width: 1
                border.color: FlowTheme.glassBorder
                Text {
                    anchors.centerIn: parent
                    text: FlowTheme.darkMode ? "Dark" : "Light"
                    font.pixelSize: 12
                    font.weight: Font.Medium
                    color: FlowTheme.textPrimary
                }
                MouseArea { anchors.fill: parent; onClicked: FlowTheme.darkMode = !FlowTheme.darkMode }
            }
        }

        // Volume & Brightness Sliders
        Rectangle {
            Layout.fillWidth: true
            height: 92
            radius: 14
            color: FlowTheme.glassRaised
            border.width: 1
            border.color: FlowTheme.glassBorder

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 12
                spacing: 8

                RowLayout {
                    Text { text: "Volume"; font.pixelSize: 12; color: FlowTheme.textSecondary; Layout.preferredWidth: 72 }
                    Slider { Layout.fillWidth: true; value: 0.75 }
                }
                RowLayout {
                    Text { text: "Brightness"; font.pixelSize: 12; color: FlowTheme.textSecondary; Layout.preferredWidth: 72 }
                    Slider { Layout.fillWidth: true; value: 0.85 }
                }
            }
        }

        // Workspace Switcher
        Rectangle {
            Layout.fillWidth: true
            height: 64
            radius: 14
            color: FlowTheme.glassRaised
            border.width: 1
            border.color: FlowTheme.glassBorder

            RowLayout {
                anchors.fill: parent
                anchors.margins: 12
                spacing: 8
                Text { text: "Workspaces"; font.pixelSize: 12; color: FlowTheme.textSecondary }
                Item { Layout.fillWidth: true }
                Repeater {
                    model: [1, 2, 3, 4]
                    delegate: Rectangle {
                        width: 32; height: 32; radius: 8
                        color: controlCenter.activeWorkspace === modelData ? FlowTheme.accent : FlowTheme.glassSurface
                        border.width: 1; border.color: FlowTheme.glassBorder
                        Text {
                            anchors.centerIn: parent
                            text: modelData
                            font.pixelSize: 12
                            color: controlCenter.activeWorkspace === modelData ? "#07080D" : FlowTheme.textPrimary
                        }
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                controlCenter.activeWorkspace = modelData
                                controlCenter.switchWorkspace(modelData)
                            }
                        }
                    }
                }
            }
        }
    }
}
