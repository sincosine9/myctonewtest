import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import ".."
import "../components"

Rectangle {
    id: root
    
    color: Theme.background
    
    Flickable {
        anchors.fill: parent
        contentHeight: mainLayout.implicitHeight + 48
        clip: true
        
        ColumnLayout {
            id: mainLayout
            width: parent.width
            spacing: Theme.spacingXLarge
            
            anchors.margins: Theme.spacingXLarge
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            
            // Top operation area
            RowLayout {
                Layout.fillWidth: true
                spacing: Theme.spacingNormal
                
                // Left: Back button and title
                RowLayout {
                    spacing: Theme.spacingMedium
                    
                    // Back button
                    Button {
                        implicitWidth: 40
                        implicitHeight: 40
                        
                        contentItem: Text {
                            text: "←"
                            font.pixelSize: Theme.fontSizeLarge
                            color: Theme.textPrimary
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                        
                        background: Rectangle {
                            color: parent.hovered ? "#F0F0F0" : "transparent"
                            radius: Theme.radiusMedium
                            border.color: Theme.divider
                            border.width: 1
                        }
                        
                        property bool hovered: backMouseArea.containsMouse
                        
                        MouseArea {
                            id: backMouseArea
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                console.log("Back button clicked")
                            }
                        }
                    }
                    
                    // Title section
                    ColumnLayout {
                        spacing: 4
                        
                        Text {
                            text: "合同主体变更记录"
                            font.pixelSize: Theme.fontSizeXXLarge
                            font.weight: Font.Bold
                            color: Theme.textPrimary
                        }
                        
                        Text {
                            text: "合同: 2024年度技术服务框架协议"
                            font.pixelSize: Theme.fontSizeNormal
                            color: Theme.textSecondary
                        }
                    }
                }
                
                // Middle: Spring
                Item {
                    Layout.fillWidth: true
                }
                
                // Right: Add button
                PrimaryButton {
                    text: "+ 添加变更记录"
                    primary: true
                    onClicked: {
                        console.log("Add change record clicked")
                    }
                }
            }
            
            // Filter and sort area
            RowLayout {
                Layout.fillWidth: true
                spacing: Theme.spacingSmall
                
                // Search box
                TextField {
                    id: searchField
                    Layout.fillWidth: true
                    placeholderText: "搜索变更原因或操作人"
                    
                    leftPadding: 40
                    implicitHeight: 40
                    
                    background: Rectangle {
                        color: "#F5F7FA"
                        radius: Theme.radiusMedium
                        border.color: searchField.activeFocus ? Theme.primary : "transparent"
                        border.width: 2
                    }
                    
                    // Search icon
                    Text {
                        anchors.left: parent.left
                        anchors.leftMargin: Theme.spacingMedium
                        anchors.verticalCenter: parent.verticalCenter
                        text: "🔍"
                        font.pixelSize: Theme.fontSizeNormal
                        color: Theme.textHint
                    }
                }
                
                // Sort dropdown
                ComboBox {
                    id: sortComboBox
                    implicitWidth: 200
                    implicitHeight: 40
                    
                    model: ["按日期降序", "按日期升序", "按操作人"]
                    
                    contentItem: RowLayout {
                        spacing: Theme.spacingSmall
                        
                        Text {
                            text: "↕"
                            font.pixelSize: Theme.fontSizeMedium
                            color: Theme.textSecondary
                        }
                        
                        Text {
                            text: sortComboBox.displayText
                            font.pixelSize: Theme.fontSizeNormal
                            color: Theme.textPrimary
                            verticalAlignment: Text.AlignVCenter
                            Layout.fillWidth: true
                        }
                        
                        Text {
                            text: "▼"
                            font.pixelSize: Theme.fontSizeSmall
                            color: Theme.textSecondary
                        }
                    }
                    
                    background: Rectangle {
                        color: Theme.surface
                        radius: Theme.radiusMedium
                        border.color: Theme.divider
                        border.width: 1
                    }
                }
            }
            
            // Timeline area
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 0
                
                Repeater {
                    model: changeRecordsModel
                    
                    TimelineItem {
                        Layout.fillWidth: true
                        isFirst: index === 0
                        isLast: index === changeRecordsModel.count - 1
                        
                        card.date: model.date
                        card.beforeParty: model.beforeParty
                        card.afterParty: model.afterParty
                        card.reason: model.reason
                        card.operator: model.operator
                        card.remark: model.remark
                    }
                }
            }
        }
    }
    
    // Sample data model
    ListModel {
        id: changeRecordsModel
        
        ListElement {
            date: "2024年6月1日"
            beforeParty: "创新科技有限公司"
            afterParty: "创新科技集团股份有限公司"
            reason: "公司完成股份制改造，主体性质变更"
            operator: "李晓明"
            remark: "已完成工商变更登记"
        }
        
        ListElement {
            date: "2024年3月15日"
            beforeParty: "创新科技有限公司"
            afterParty: "创新科技有限公司"
            reason: "法定代表人变更，由张三变更为李四"
            operator: "王芳"
            remark: "已更新营业执照"
        }
        
        ListElement {
            date: "2023年12月20日"
            beforeParty: "原科技公司"
            afterParty: "创新科技有限公司"
            reason: "公司名称变更"
            operator: "赵敏"
            remark: "已通知各相关方"
        }
        
        ListElement {
            date: "2023年9月10日"
            beforeParty: "原科技公司"
            afterParty: "原科技公司"
            reason: "注册资本增加，由100万元增至500万元"
            operator: "李晓明"
            remark: "已完成增资手续"
        }
    }
}
