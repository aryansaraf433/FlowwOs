import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: lockScreen
    anchors.fill: parent

    signal unlocked()

    Column {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.topMargin: 96
        spacing: 8

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatDateTime(new Date(), "hh:mm")
            font.family: FlowTheme.fontFamily
            font.pixelSize: 72
            font.weight: Font.Medium
            color: FlowTheme.textPrimary
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatDateTime(new Date(), "dddd, MMMM d")
            font.family: FlowTheme.fontFamily
            font.pixelSize: 18
            color: FlowTheme.textSecondary
        }
    }

    // Minimalist glass password pill
    Rectangle {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 96
        width: 260
        height: 44
        radius: FlowTheme.pillRadius
        color: FlowTheme.glassSurface
        border.width: 1
        border.color: FlowTheme.glassBorder

        TextField {
            id: passInput
            anchors.fill: parent
            anchors.leftMargin: 16
            anchors.rightMargin: 16
            echoMode: TextInput.Password
            placeholderText: "Enter password"
            color: FlowTheme.textPrimary
            horizontalAlignment: Text.AlignHCenter
            background: Item {}
            onAccepted: lockScreen.unlocked()
        }
    }
}
