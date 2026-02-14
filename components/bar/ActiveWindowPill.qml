import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick

import qs.components
import qs.colors
import qs.components.styled

Pill {
    id: root
    readonly property Toplevel activeWindow: ToplevelManager.activeToplevel
    backgroundColor: M3Colors.color.surface_container_high
    leftBubbleColor: M3Colors.color.primary
    leftContent: StyledText {
        anchors.centerIn: parent
        color: M3Colors.color.on_primary
        text: Hyprland.focusedWorkspace?.id ?? ""
    }

    rightContent: StyledText {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 1
        color: M3Colors.color.secondary
        text: (root.activeWindow?.activated && root.activeWindow?.title) ? (root.activeWindow.appId.includes('.') ? root.activeWindow.title : root.activeWindow.appId) : "Desktop"
        elide: Text.ElideRight
        maximumLineCount: 1
        width: Math.min(implicitWidth, 100)
    }
}
