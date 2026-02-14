import Quickshell
import Quickshell.Io
import QtQuick

import qs.components
import qs.colors

PanelWindow {
    id: root
    property real cornerSize: 50
    property color bg: M3Colors.color.background
    property bool revealed: false

    visible: true
    implicitWidth: 350
    implicitHeight: Screen.height / 1.5
    anchors {
        top: true
        left: true
    }
    exclusiveZone: 1
    color: "transparent"

    mask: Region {
        item: slideContainer
    }

    Rectangle {
        id: slideContainer
        anchors.left: parent.left  // Changed from right to left
        anchors.leftMargin: root.revealed ? 0 : -parent.width  // Changed to leftMargin
        height: parent.height
        width: parent.width
        color: "transparent"

        Rectangle {
            anchors.left: parent.left  // Changed from right to left
            anchors.top: parent.top
            height: parent.height - root.cornerSize
            width: parent.width - root.cornerSize
            color: root.bg
            bottomRightRadius: root.cornerSize / 2  // Changed from bottomLeftRadius
        }

        Rectangle {
            anchors.right: parent.right  // Changed from left to right
            anchors.top: parent.top
            height: root.cornerSize
            width: root.cornerSize
            color: "transparent"

            Corner {
                anchors.fill: parent
                color: root.bg
                cornerType: "inverted"
                corners: [1]  // Changed corner index
            }
        }

        Rectangle {
            anchors.left: parent.left  // Changed from right to left
            anchors.bottom: parent.bottom
            height: root.cornerSize
            width: root.cornerSize
            color: "transparent"

            Corner {
                anchors.fill: parent
                color: root.bg
                cornerType: "inverted"
                corners: [1]  // Changed corner index
            }
        }

        Behavior on anchors.leftMargin {
            // Changed from rightMargin
            NumberAnimation {
                duration: 200
                easing.type: Easing.OutCubic
            }
        }
    }

    IpcHandler {
        target: "LeftSidebar"
        function open(): void {
            root.revealed = true;
        }
        function close(): void {
            root.revealed = false;
        }
        function toggle(): void {
            root.revealed = !root.revealed;
        }
    }
}
