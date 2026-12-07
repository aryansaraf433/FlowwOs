pragma Singleton
import QtQuick

QtObject {
    id: theme

    property bool darkMode: true
    property color accent: "#38BDF8"

    // Surface fills ("Fluid Glass" Dark & Light Mode)
    readonly property color glassSurface: darkMode ? Qt.rgba(20/255, 24/255, 32/255, 0.55)
                                                   : Qt.rgba(245/255, 247/255, 250/255, 0.65)
    readonly property color glassRaised:  darkMode ? Qt.rgba(30/255, 36/255, 48/255, 0.72)
                                                   : Qt.rgba(255/255, 255/255, 255/255, 0.80)
    // Specular Edge (1px crisp glass highlight)
    readonly property color glassBorder:  darkMode ? Qt.rgba(1, 1, 1, 0.14)
                                                   : Qt.rgba(1, 1, 1, 0.50)

    // Typography & Text Roles
    readonly property string fontFamily: "Inter"
    readonly property color textPrimary:   darkMode ? "#EEF0F5" : "#111827"
    readonly property color textSecondary: darkMode ? "#A3A9B8" : "#4B5565"
    readonly property color textMuted:     darkMode ? "#7A8296" : "#6B7487"

    // Radii & Blur
    readonly property int windowRadius: 14
    readonly property int pillRadius:   22
    readonly property int squircleRadius: 10
    readonly property int blurRadius:   26
}
