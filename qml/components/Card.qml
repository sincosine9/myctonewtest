import QtQuick
import QtQuick.Layouts
import ".."

Rectangle {
    id: root
    
    default property alias content: contentItem.data
    
    color: Theme.surface
    radius: Theme.radiusLarge
    border.color: Theme.divider
    border.width: 1
    
    Item {
        id: contentItem
        anchors.fill: parent
    }
}
