import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import ".."

Card {
    id: root
    
    property string date: ""
    property string beforeParty: ""
    property string afterParty: ""
    property string reason: ""
    property string operator: ""
    property string remark: ""
    
    implicitHeight: cardLayout.implicitHeight
    
    ColumnLayout {
        id: cardLayout
        anchors.fill: parent
        anchors.margins: Theme.spacingLarge
        spacing: Theme.spacingNormal
        
        // Date header
        Text {
            text: root.date
            font.pixelSize: Theme.fontSizeMedium
            font.weight: Font.Bold
            color: Theme.textPrimary
            Layout.fillWidth: true
        }
        
        // Main content grid
        GridLayout {
            columns: 2
            columnSpacing: Theme.spacingXLarge
            rowSpacing: Theme.spacingNormal
            Layout.fillWidth: true
            
            // Change Before
            ColumnLayout {
                spacing: Theme.spacingSmall
                Layout.fillWidth: true
                
                Text {
                    text: "变更前主体 (甲方)"
                    font.pixelSize: Theme.fontSizeSmall
                    color: Theme.textSecondary
                }
                
                Text {
                    text: root.beforeParty
                    font.pixelSize: Theme.fontSizeNormal
                    color: Theme.textPrimary
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }
            }
            
            // Change After
            ColumnLayout {
                spacing: Theme.spacingSmall
                Layout.fillWidth: true
                
                Text {
                    text: "变更后主体 (甲方)"
                    font.pixelSize: Theme.fontSizeSmall
                    color: Theme.textSecondary
                }
                
                Text {
                    text: root.afterParty
                    font.pixelSize: Theme.fontSizeNormal
                    color: Theme.textPrimary
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }
            }
            
            // Change Reason (spans 2 columns)
            ColumnLayout {
                spacing: Theme.spacingSmall
                Layout.fillWidth: true
                Layout.columnSpan: 2
                
                Text {
                    text: "变更原因"
                    font.pixelSize: Theme.fontSizeSmall
                    color: Theme.textSecondary
                }
                
                Text {
                    text: root.reason
                    font.pixelSize: Theme.fontSizeNormal
                    color: Theme.textPrimary
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }
            }
        }
        
        // Divider
        Rectangle {
            Layout.fillWidth: true
            Layout.leftMargin: -Theme.spacingLarge
            Layout.rightMargin: -Theme.spacingLarge
            height: 1
            color: Theme.divider
        }
        
        // Bottom info row
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.spacingNormal
            
            Text {
                text: "操作人: " + root.operator
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.textPrimary
            }
            
            Item {
                Layout.fillWidth: true
            }
            
            Text {
                text: "备注: " + root.remark
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.textSecondary
            }
        }
    }
}
