pragma Singleton
import QtQuick

QtObject {
    readonly property color primary: "#1976D2"
    readonly property color primaryDark: "#1565C0"
    readonly property color primaryLight: "#E3F2FD"
    readonly property color accent: "#2196F3"
    
    readonly property color background: "#F5F7FA"
    readonly property color surface: "#FFFFFF"
    readonly property color divider: "#E0E0E0"
    
    readonly property color textPrimary: "#212121"
    readonly property color textSecondary: "#757575"
    readonly property color textHint: "#9E9E9E"
    
    readonly property color success: "#4CAF50"
    readonly property color warning: "#FF9800"
    readonly property color error: "#F44336"
    readonly property color info: "#2196F3"
    
    readonly property int radiusSmall: 4
    readonly property int radiusMedium: 8
    readonly property int radiusLarge: 12
    readonly property int radiusXLarge: 16
    
    readonly property int spacingTiny: 4
    readonly property int spacingSmall: 8
    readonly property int spacingMedium: 12
    readonly property int spacingNormal: 16
    readonly property int spacingLarge: 20
    readonly property int spacingXLarge: 24
    
    readonly property int fontSizeSmall: 12
    readonly property int fontSizeNormal: 14
    readonly property int fontSizeMedium: 16
    readonly property int fontSizeLarge: 18
    readonly property int fontSizeXLarge: 20
    readonly property int fontSizeXXLarge: 24
}
