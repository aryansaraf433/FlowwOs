import QtQuick
import QtQuick.Layouts

Rectangle {
    id: topBar
    height: 36
    width: parent ? parent.width : 1280
    color: FlowTheme.glassSurface
    border.width: 1
    border.color: FlowTheme.glassBorder

    property string activeApp: "Desktop"
    signal toggleStartMenu()
    signal toggleControlCenter()

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 16
        anchors.rightMargin: 16
        spacing: 12

        // Left: Flowwos logo pill + active app/workspace name
        Rectangle {
            radius: 8
            color: FlowTheme.glassRaised
            border.width: 1
            border.color: FlowTheme.glassBorder
            implicitWidth: logoText.implicitWidth + 20
            height: 24

            Text {
                id: logoText
                anchors.centerIn: parent
                text: "Flowwos"
                font.family: FlowTheme.fontFamily
                font.pixelSize: 13
                font.weight: Font.Medium
                color: FlowTheme.textPrimary
            }

            MouseArea {
                anchors.fill: parent
                onClicked: topBar.toggleStartMenu()
            }
        }

        Text {
            text: topBar.activeApp
            font.family: FlowTheme.fontFamily
            font.pixelSize: 13
            color: FlowTheme.textSecondary
        }

        Item { Layout.fillWidth: true }

        // Right: Compact status icons + Control Center trigger + Date/Time
        Rectangle {
            radius: 8
            color: FlowTheme.glassRaised
            border.width: 1
            border.color: FlowTheme.glassBorder
            implicitWidth: trayRow.implicitWidth + 20
            height: 24

            Row {
                id: trayRow
                anchors.centerIn: parent
                spacing: 12

                Text { text: "Wi-Fi"; font.pixelSize: 12; color: FlowTheme.textSecondary }
                Text { text: "Vol";   font.pixelSize: 12; color: FlowTheme.textSecondary }
                Text { text: "100%";  font.pixelSize: 12; color: FlowTheme.textSecondary }
                Text {
                    text: Qt.formatDateTime(new Date(), "ddd MMM d  hh:mm")
                    font.pixelSize: 12
                    font.weight: Font.Medium
                    color: FlowTheme.textPrimary
                }
            }

            MouseArea {
                anchors.fill: parent
                onClicked: topBar.toggleControlCenter()
            }
        }
    }
}
