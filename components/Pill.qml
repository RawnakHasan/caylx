// DynamicBubble.qml
import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    // Properties to hold custom content
    default property alias contentData: contentLoader.data
    property alias leftContent: leftLoader.children
    property alias rightContent: rightLoader.children
    property alias mouseArea: mouseArea

    // Styling properties
    property color backgroundColor: "green"
    property color leftBubbleColor: "blue"
    property color rightBubbleColor: backgroundColor
    property int bubbleRadius: 30
    property int bubbleHeight: 30
    property int spacing: 0
    property int padding: 0
    property int leftMargin: 5
    property int rightMargin: 5

    implicitWidth: rowLayout.implicitWidth
    implicitHeight: bubbleHeight
    color: backgroundColor
    radius: bubbleRadius

    RowLayout {
        id: rowLayout
        anchors.fill: parent
        spacing: root.spacing

        Rectangle {
            id: leftBubble
            Layout.fillHeight: true
            Layout.preferredWidth: Math.max(leftLoader.childrenRect.width + root.padding * 2 + root.leftMargin + root.rightMargin, root.bubbleHeight)
            Layout.minimumWidth: root.bubbleHeight
            color: root.leftBubbleColor
            radius: root.bubbleRadius

            Item {
                id: leftLoader
                anchors.centerIn: parent
                // Don't bind width/height - let children determine natural size
            }
        }

        Rectangle {
            id: rightBubble
            Layout.fillHeight: true
            Layout.preferredWidth: Math.max(rightLoader.childrenRect.width + root.padding * 2 + root.leftMargin + root.rightMargin, root.bubbleHeight)
            Layout.minimumWidth: root.bubbleHeight
            color: root.rightBubbleColor
            radius: root.bubbleRadius

            Item {
                id: rightLoader
                anchors.centerIn: parent
                // Don't bind width/height - let children determine natural size
            }
        }

        // For default content (when using the component as container)
        Item {
            id: contentLoader
            visible: false
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        enabled: false  // Disabled by default
    }
}
