import QtQuick
import Quickshell.Io

import qs.components
import qs.colors
import qs.config

Rectangle {
    id: root
    property bool active: false
    property string scriptDir: Directories.shellScriptsDir

    // qmllint disable missing-property
    property real itemWidth: Appearance.sidebar.itemWidth
    property real itemHeight: Appearance.sidebar.itemHeight
    property real inactiveItemCornerRadius: Appearance.sidebar.inactiveItemCornerRadius
    property real activeItemCornerRadius: Appearance.sidebar.activeItemCornerRadius
    property real itemIconSize: Appearance.sidebar.itemIconSize
    // qmllint enable missing-property

    height: root.itemHeight
    width: root.itemWidth
    radius: root.active ? root.activeItemCornerRadius : root.inactiveItemCornerRadius
    color: root.active ? M3Colors.color.primary : M3Colors.color.secondary

    Process {
        id: songrec
        running: root.active
        command: ["sh", "-c", `${root.scriptDir}/shell/songrec.sh`]

        onExited: {
            root.active = false;
        }
    }

    // Animate radius changes
    Behavior on radius {
        NumberAnimation {
            duration: 300
            easing.type: Easing.OutCubic
        }
    }

    // Animate color changes
    Behavior on color {
        ColorAnimation {
            duration: 300
            easing.type: Easing.OutCubic
        }
    }

    MaterialSymbol {
        icon: "music_cast"
        iconSize: root.itemIconSize
        anchors.centerIn: parent
        iconColor: root.active ? M3Colors.color.on_primary : M3Colors.color.on_secondary
    }

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            root.active = !root.active;
        }
    }
}
