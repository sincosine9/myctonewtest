import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import ".."

Item {
    id: root
    
    property bool isFirst: false
    property bool isLast: false
    property alias card: changeCard
    
    implicitHeight: timelineLayout.implicitHeight
    implicitWidth: timelineLayout.implicitWidth
    
    RowLayout {
        id: timelineLayout
        anchors.fill: parent
        spacing: Theme.spacingLarge
        
        // Timeline visual column
        ColumnLayout {
            spacing: 0
            Layout.alignment: Qt.AlignTop
            Layout.preferredWidth: 24
            
            // Top connecting line
            Rectangle {
                Layout.preferredWidth: 2
                Layout.preferredHeight: 20
                Layout.alignment: Qt.AlignHCenter
                color: Theme.divider
                visible: !root.isFirst
            }
            
            // Timeline icon
            Rectangle {
                Layout.preferredWidth: 24
                Layout.preferredHeight: 24
                Layout.alignment: Qt.AlignHCenter
                radius: 6
                color: Theme.primaryLight
                border.color: Theme.primary
                border.width: 2
                
                // Icon inside
                Text {
                    anchors.centerIn: parent
                    text: "📄"
                    font.pixelSize: 12
                }
            }
            
            // Bottom connecting line
            Rectangle {
                Layout.preferredWidth: 2
                Layout.fillHeight: true
                Layout.minimumHeight: root.isLast ? 0 : 40
                Layout.alignment: Qt.AlignHCenter
                color: Theme.divider
                visible: !root.isLast
            }
        }
        
        // Content card
        ChangeRecordCard {
            id: changeCard
            Layout.fillWidth: true
        }
    }
}
