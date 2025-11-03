import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import ".."

Button {
    id: root
    
    property bool primary: false
    property string iconSource: ""
    
    implicitHeight: 40
    implicitWidth: contentItem.implicitWidth + leftPadding + rightPadding
    
    leftPadding: 20
    rightPadding: 20
    
    contentItem: RowLayout {
        spacing: Theme.spacingSmall
        
        Image {
            source: root.iconSource
            visible: root.iconSource !== ""
            Layout.preferredWidth: 16
            Layout.preferredHeight: 16
            fillMode: Image.PreserveAspectFit
        }
        
        Text {
            text: root.text
            font.pixelSize: Theme.fontSizeNormal
            font.weight: Font.Medium
            color: root.primary ? Theme.surface : Theme.textPrimary
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter
        }
    }
    
    background: Rectangle {
        color: root.primary ? (root.hovered ? Theme.primaryDark : Theme.primary) : (root.hovered ? "#F0F0F0" : "transparent")
        radius: Theme.radiusMedium
        border.color: root.primary ? "transparent" : Theme.divider
        border.width: root.primary ? 0 : 1
        
        Behavior on color {
            ColorAnimation { duration: 150 }
        }
    }
    
    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
    
    property bool hovered: mouseArea.containsMouse
}
