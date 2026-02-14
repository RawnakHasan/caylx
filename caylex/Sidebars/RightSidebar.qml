import Quickshell
import Quickshell.Io
import QtQuick

import qs.components
import qs.config
import qs.components.sidebars

PanelWindow {
    id: rightsidebar

    // qmllint disable missing-property
    property real cornerSize: Appearance.sidebar.cornerSize
    property color bg: Appearance.sidebar.bgColor
    property real mainContainerWidth: Appearance.sidebar.width
    property real mainContainerHeight: Appearance.sidebar.height
    property real containerWidth: Appearance.sidebar.containerWidth
    property real containerHeight: Appearance.sidebar.containerHeight
    property real containerCornerRadius: Appearance.sidebar.containerRadius
    property real itemContainerHeight: Appearance.sidebar.itemContainerHeight
    property real itemContainerWidth: Appearance.sidebar.itemContainerWidth
    property real itemContainerCornerRadius: Appearance.sidebar.itemContainerCornerRadius
    // qmllint enable missing-property

    property bool revealed: false

    visible: true
    implicitWidth: rightsidebar.mainContainerWidth
    implicitHeight: rightsidebar.mainContainerHeight
    anchors {
        top: true
        right: true
    }
    exclusiveZone: 1
    color: "transparent"

    // WlrLayershell.keyboardFocus: rightsidebar.revealed ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

    mask: Region {
        item: slideContainer
    }

    Rectangle {
        id: slideContainer
        anchors.right: parent.right
        anchors.rightMargin: rightsidebar.revealed ? 0 : -parent.width
        height: parent.height
        width: parent.width
        color: "transparent"

        Rectangle {
            anchors.right: parent.right
            anchors.top: parent.top
            height: rightsidebar.containerHeight
            width: rightsidebar.containerWidth
            color: rightsidebar.bg
            bottomLeftRadius: rightsidebar.containerCornerRadius

            RightsidebarContainer {
                anchors.centerIn: parent
                color: "transparent"
                height: rightsidebar.itemContainerHeight
                width: rightsidebar.itemContainerWidth
                radius: rightsidebar.itemContainerCornerRadius
            }
        }

        Rectangle {
            anchors.left: parent.left
            anchors.top: parent.top
            height: rightsidebar.cornerSize
            width: rightsidebar.cornerSize
            color: "transparent"

            Corner {
                anchors.fill: parent
                color: rightsidebar.bg
                cornerType: "inverted"
                corners: [0]
            }
        }

        Rectangle {
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            height: rightsidebar.cornerSize
            width: rightsidebar.cornerSize
            color: "transparent"

            Corner {
                anchors.fill: parent
                color: rightsidebar.bg
                cornerType: "inverted"
                corners: [0]
            }
        }

        Behavior on anchors.rightMargin {
            NumberAnimation {
                duration: 200
                easing.type: Easing.OutCubic
            }
        }
    }

    IpcHandler {
        target: "RightSidebar"
        function open(): void {
            rightsidebar.revealed = true;
        }
        function close(): void {
            rightsidebar.revealed = false;
        }
        function toggle(): void {
            rightsidebar.revealed = !rightsidebar.revealed;
        }
    }
}
