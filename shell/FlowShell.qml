import QtQuick

Item {
    id: shellRoot
    width: 1280
    height: 720

    property bool locked: false
    property bool showStartMenu: false
    property bool showControlCenter: false
    property bool showLaunchpad: false

    Rectangle {
        anchors.fill: parent
        color: FlowTheme.darkMode ? "#0B0D14" : "#F5F7FA"
    }

    TopBar {
        id: topBar
        anchors.top: parent.top
        onToggleStartMenu: {
            shellRoot.showStartMenu = !shellRoot.showStartMenu
            shellRoot.showControlCenter = false
        }
        onToggleControlCenter: {
            shellRoot.showControlCenter = !shellRoot.showControlCenter
            shellRoot.showStartMenu = false
        }
    }

    FloatingDock {
        id: dock
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 14
        onOpenStartMenu: {
            shellRoot.showStartMenu = !shellRoot.showStartMenu
            shellRoot.showControlCenter = false
        }
        onOpenLaunchpad: shellRoot.showLaunchpad = !shellRoot.showLaunchpad
        onLaunchApp: (appId) => { topBar.activeApp = appId }
    }

    StartMenu {
        visible: shellRoot.showStartMenu
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: dock.top
        anchors.bottomMargin: 12
        onLaunchApp: (appId) => {
            topBar.activeApp = appId
            shellRoot.showStartMenu = false
        }
    }

    ControlCenter {
        visible: shellRoot.showControlCenter
        anchors.top: topBar.bottom
        anchors.topMargin: 12
        anchors.right: parent.right
        anchors.rightMargin: 16
    }

    Launchpad {
        visible: shellRoot.showLaunchpad
        onCloseRequested: shellRoot.showLaunchpad = false
        onLaunchApp: (appName) => { topBar.activeApp = appName }
    }

    LockScreen {
        visible: shellRoot.locked
        onUnlocked: shellRoot.locked = false
    }
}
